package com.itsm.ticket.service.storage;

import java.io.InputStream;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import io.minio.BucketExistsArgs;
import io.minio.GetObjectArgs;
import io.minio.GetPresignedObjectUrlArgs;
import io.minio.MakeBucketArgs;
import io.minio.MinioClient;
import io.minio.PutObjectArgs;
import io.minio.RemoveObjectArgs;
import io.minio.http.Method;
import jakarta.annotation.PostConstruct;

@Service
@ConditionalOnProperty(name = "itsm.storage.type", havingValue = "minio")
public class MinioStorageServiceImpl implements IStorageService
{
    private static final Logger log = LoggerFactory.getLogger(MinioStorageServiceImpl.class);

    @Value("${itsm.storage.minio.endpoint}")
    private String endpoint;

    @Value("${itsm.storage.minio.access-key}")
    private String accessKey;

    @Value("${itsm.storage.minio.secret-key}")
    private String secretKey;

    @Value("${itsm.storage.minio.bucket}")
    private String bucket;

    private MinioClient client;

    @PostConstruct
    public void init()
    {
        client = MinioClient.builder()
            .endpoint(endpoint)
            .credentials(accessKey, secretKey)
            .build();
        try
        {
            boolean exists = client.bucketExists(BucketExistsArgs.builder().bucket(bucket).build());
            if (!exists)
            {
                client.makeBucket(MakeBucketArgs.builder().bucket(bucket).build());
                log.info("MinIO Bucket创建成功: {}", bucket);
            }
        }
        catch (Exception e)
        {
            log.error("MinIO初始化失败", e);
        }
    }

    @Override
    public String upload(MultipartFile file, String directory) throws Exception
    {
        String objectName = directory + "/" + System.currentTimeMillis() + "_" + file.getOriginalFilename();
        client.putObject(
            PutObjectArgs.builder()
                .bucket(bucket)
                .object(objectName)
                .stream(file.getInputStream(), file.getSize(), -1)
                .contentType(file.getContentType())
                .build()
        );
        log.info("MinIO文件上传成功: {}", objectName);
        return objectName;
    }

    @Override
    public InputStream download(String fileUrl) throws Exception
    {
        return client.getObject(
            GetObjectArgs.builder()
                .bucket(bucket)
                .object(fileUrl)
                .build()
        );
    }

    @Override
    public boolean delete(String fileUrl) throws Exception
    {
        client.removeObject(
            RemoveObjectArgs.builder()
                .bucket(bucket)
                .object(fileUrl)
                .build()
        );
        log.info("MinIO文件删除成功: {}", fileUrl);
        return true;
    }

    @Override
    public String getAccessUrl(String fileUrl)
    {
        try
        {
            return client.getPresignedObjectUrl(
                GetPresignedObjectUrlArgs.builder()
                    .bucket(bucket)
                    .object(fileUrl)
                    .method(Method.GET)
                    .expiry(3600)
                    .build()
            );
        }
        catch (Exception e)
        {
            log.warn("MinIO预签名URL生成失败: {}", fileUrl, e);
            return fileUrl;
        }
    }
}

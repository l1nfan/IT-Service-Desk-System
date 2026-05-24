package com.itsm.ticket.service.storage;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import com.itsm.common.config.ItsmConfig;
import com.itsm.common.utils.file.FileUploadUtils;

@Service
@ConditionalOnProperty(name = "itsm.storage.type", havingValue = "local", matchIfMissing = true)
public class LocalStorageServiceImpl implements IStorageService
{
    private static final Logger log = LoggerFactory.getLogger(LocalStorageServiceImpl.class);

    @Override
    public String upload(MultipartFile file, String directory) throws Exception
    {
        String filePath = FileUploadUtils.upload(directory, file);
        log.info("本地文件上传成功: {}", filePath);
        return filePath;
    }

    @Override
    public InputStream download(String fileUrl) throws Exception
    {
        String localPath = ItsmConfig.getProfile() + fileUrl;
        File file = new File(localPath);
        if (!file.exists())
        {
            throw new RuntimeException("文件不存在: " + fileUrl);
        }
        return new FileInputStream(file);
    }

    @Override
    public boolean delete(String fileUrl) throws Exception
    {
        String localPath = ItsmConfig.getProfile() + fileUrl;
        File file = new File(localPath);
        if (file.exists())
        {
            boolean deleted = file.delete();
            log.info("本地文件删除: {}, 结果: {}", localPath, deleted);
            return deleted;
        }
        return false;
    }

    @Override
    public String getAccessUrl(String fileUrl)
    {
        return fileUrl;
    }
}

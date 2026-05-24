package com.itsm.ticket.service.storage;

import java.io.ByteArrayInputStream;
import java.lang.reflect.Field;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.web.multipart.MultipartFile;
import io.minio.GetPresignedObjectUrlArgs;
import io.minio.MinioClient;
import io.minio.PutObjectArgs;
import io.minio.RemoveObjectArgs;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class StorageServiceTest
{
    @Mock
    private MinioClient minioClient;

    private LocalStorageServiceImpl localStorageService;

    private MinioStorageServiceImpl minioStorageService;

    @BeforeEach
    void setUp() throws Exception
    {
        localStorageService = new LocalStorageServiceImpl();
        minioStorageService = new MinioStorageServiceImpl();
        // 通过反射注入 bucket 和 minioClient
        setField(minioStorageService, "bucket", "test-bucket");
        setField(minioStorageService, "client", minioClient);
    }

    private void setField(Object target, String fieldName, Object value) throws Exception
    {
        Field field = target.getClass().getDeclaredField(fieldName);
        field.setAccessible(true);
        field.set(target, value);
    }

    @Test
    @DisplayName("LocalStorageServiceImpl.getAccessUrl返回原始路径")
    void localStorage_getAccessUrl_returnsOriginalPath()
    {
        String fileUrl = "/upload/2026/test.txt";
        String result = localStorageService.getAccessUrl(fileUrl);
        assertEquals(fileUrl, result);
    }

    @Test
    @DisplayName("MinioStorageServiceImpl.getAccessUrl返回预签名URL")
    void minioStorage_getAccessUrl_returnsPresignedUrl() throws Exception
    {
        String fileUrl = "upload/test.txt";
        String presignedUrl = "http://localhost:9000/test-bucket/upload/test.txt?X-Amz-Signature=abc";
        when(minioClient.getPresignedObjectUrl(any(GetPresignedObjectUrlArgs.class)))
            .thenReturn(presignedUrl);
        String result = minioStorageService.getAccessUrl(fileUrl);
        assertEquals(presignedUrl, result);
        verify(minioClient).getPresignedObjectUrl(any(GetPresignedObjectUrlArgs.class));
    }

    @Test
    @DisplayName("MinioStorageServiceImpl.delete调用removeObject")
    void minioStorage_delete_callsRemoveObject() throws Exception
    {
        String fileUrl = "upload/test.txt";
        boolean result = minioStorageService.delete(fileUrl);
        assertTrue(result);
        verify(minioClient).removeObject(any(RemoveObjectArgs.class));
    }

    @Test
    @DisplayName("MinioStorageServiceImpl.upload调用putObject")
    void minioStorage_upload_callsPutObject() throws Exception
    {
        MultipartFile file = new MockMultipartFile(
            "file", "test.txt", "text/plain", "hello".getBytes());
        String directory = "upload";
        String result = minioStorageService.upload(file, directory);
        assertNotNull(result);
        assertTrue(result.startsWith(directory + "/"));
        assertTrue(result.endsWith("_test.txt"));
        verify(minioClient).putObject(any(PutObjectArgs.class));
    }
}

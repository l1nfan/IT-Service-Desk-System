package com.itsm.ticket.service.storage;

import java.io.InputStream;
import org.springframework.web.multipart.MultipartFile;

public interface IStorageService
{
    String upload(MultipartFile file, String directory) throws Exception;

    InputStream download(String fileUrl) throws Exception;

    boolean delete(String fileUrl) throws Exception;

    String getAccessUrl(String fileUrl);
}

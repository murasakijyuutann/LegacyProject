package com.example.repository;

import com.example.model.User;
import java.util.List;

/**
 * SPRING BOOT EQUIVALENT: Your MyBatis @Mapper interfaces — identical.
 * The XML SQL is in resources/mappers/UserMapper.xml
 * Spring wires this automatically via MapperScannerConfigurer in applicationContext.xml.
 */
public interface UserRepository {
    List<User> findAll();
    User findById(Integer id);
    void insert(User user);
    void update(User user);
    void delete(Integer id);
}

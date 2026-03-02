package com.example.service;

import com.example.model.User;
import com.example.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * SPRING BOOT EQUIVALENT: Identical. @Service, @Autowired, @Transactional —
 * exact same annotations, exact same behavior.
 * This layer looks completely modern because it IS — Spring annotations
 * didn't change between legacy Spring and Spring Boot.
 */
@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    public List<User> findAll() {
        return userRepository.findAll();
    }

    public User findById(Integer id) {
        return userRepository.findById(id);
    }

    @Transactional
    public void create(User user) {
        userRepository.insert(user);
    }

    @Transactional
    public void update(User user) {
        userRepository.update(user);
    }

    @Transactional
    public void delete(Integer id) {
        userRepository.delete(id);
    }
}

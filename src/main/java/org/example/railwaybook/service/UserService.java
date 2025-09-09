package org.example.railwaybook.service;

import org.example.railwaybook.entity.User;
import java.util.List;
import java.util.Optional;

public interface UserService {
    User registerUser(User user);
    Optional<User> findByUsername(String username);
    Optional<User> findByEmail(String email);
    boolean existsByUsername(String username);
    boolean existsByEmail(String email);
    boolean existsByIdCard(String idCard);
    List<User> findAllUsers();
    User updateUser(User user);
    void deleteUser(Long id);
    User findById(Long id);
    boolean isAdmin(String username);
}
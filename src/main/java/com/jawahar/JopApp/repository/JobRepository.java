package com.jawahar.JopApp.repository;

import com.jawahar.JopApp.model.Job;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface JobRepository extends JpaRepository<Job, Long> {
    List<Job> findTop6ByOrderByIdDesc();
}

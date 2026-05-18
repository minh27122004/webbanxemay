package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.DataJobError;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface DataJobErrorRepository extends JpaRepository<DataJobError, Long> {
    List<DataJobError> findByDataJobDataJobIdOrderByRowNumberAsc(Long dataJobId);
}

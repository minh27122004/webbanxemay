package com.gr25.thinkpro.repository;

import com.gr25.thinkpro.domain.entity.DataJob;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DataJobRepository extends JpaRepository<DataJob, Long> {
    Page<DataJob> findAllByOrderByCreatedDateDesc(Pageable pageable);
}

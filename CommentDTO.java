package com.yourapp.dto;

import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CommentDTO {
    private Long id;
    private String content;
    private String authorUsername;
    private Long authorId;
    private Long lectureId;
    private Long pollId;
    private LocalDateTime createdAt;
}

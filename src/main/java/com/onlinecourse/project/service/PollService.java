package com.onlinecourse.project.service;

import com.onlinecourse.project.model.*;
import com.onlinecourse.project.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class PollService {

    private final PollRepository pollRepository;
    private final PollOptionRepository optionRepository;
    private final VoteRepository voteRepository;
    private final UserRepository userRepository;

    public List<Poll> getAllPolls() {
        return pollRepository.findAll();
    }

    public Poll getPollById(Long id) {
        return pollRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Poll not found: " + id));
    }

    @Transactional
    public Poll createPoll(String question, List<String> options) {
        if (options == null || options.size() != 5) {
            throw new IllegalArgumentException("Exactly 5 options required");
        }
        Poll poll = new Poll();
        poll.setQuestion(question);
        pollRepository.save(poll);
        for (String text : options) {
            PollOption opt = new PollOption();
            opt.setOptionText(text);
            opt.setPoll(poll);
            optionRepository.save(opt);
        }
        return poll;
    }

    @Transactional
    public void deletePoll(Long id) {
        pollRepository.deleteById(id);
    }

    @Transactional
    public void saveOrUpdateVote(String username, Long pollId, Long optionId) {
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("User not found"));
        Poll poll = getPollById(pollId);
        PollOption option = optionRepository.findById(optionId)
                .orElseThrow(() -> new RuntimeException("Option not found"));

        Optional<Vote> existing = voteRepository.findByUserIdAndPollId(user.getId(), pollId);
        if (existing.isPresent()) {
            Vote vote = existing.get();
            vote.setSelectedOption(option);
            voteRepository.save(vote);
        } else {
            Vote vote = new Vote();
            vote.setUser(user);
            vote.setPoll(poll);
            vote.setSelectedOption(option);
            voteRepository.save(vote);
        }
    }

    public Vote getUserVoteForPoll(Long userId, Long pollId) {
        return voteRepository.findByUserIdAndPollId(userId, pollId).orElse(null);
    }

    public List<Vote> getVotesByUser(Long userId) {
        return voteRepository.findByUserId(userId);
    }
}

# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Shaelynn Nixon
## Summary
In this lab we implemented a state machine using one hot encoding and binary encoding.

## Lab Questions

### Compare and contrast One Hot and Binary encodings
Binary uses the minimum possible number of bits to represent  statesg. This minimizes the number of flip-flops needed, it makes the next-state logic much more complex.

One-Hot Encoding is simpler to implement because it assigns a dedicated bit and flip flop to every single state in the machine.

### Which method did your team find easier, and why?

one hot was easier the verilog was more intuitive and less heavily relied on kmaps.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
 should use Binary encoding when you have a large number of states or are using  hardware where flip-flops are scarce

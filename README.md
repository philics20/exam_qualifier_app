# CNA271 - Exam Qualifier Application

A dockerized CLI tool written in Rust that calculates student exam qualification based on weighted assessment averages.

## Assessment Weights
* Test 1: 30%
* Test 2: 50%
* Assignment 1: 10%
* Project: 10%
* Pass Mark: Weighted average >= 50%

## How to Run
Run the container directly from Docker Hub:

```bash
docker run -it --rm philics/exam_qualifier_app:v1.0

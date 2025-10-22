# cmake_minimum_required(VERSION <specify CMake version here>)
project(anomaly_detection C)

set(CMAKE_C_STANDARD 11)

add_executable(anomaly_detection
        __equal.m
        check_predictions.m
        estimate_gaussian.m
        gaussian_distribution.m
        identify_outliers.m
        metrics.m
        multivariate_gaussian.m
        optimal_threshold.m)

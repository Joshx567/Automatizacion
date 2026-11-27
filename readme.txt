Run a feature file
==================
...\999RubySamples>cucumber features\1calc.feature

Run a feature file without report dialog
==================================
...\999RubySamples>cucumber features\1calc.feature --publish-quiet

Run a feature file and export results to HTML format
====================================================
# -f file, -o output #
...\999RubySamples>cucumber features\1calc.feature -f html -o reports\reportExecution.html

Run an specific scenario in a feature file
==========================================
...\999RubySamples>cucumber features\1calc.feature  -t @onlyThis

Run all features
================
...\999RubySamples>cucumber features


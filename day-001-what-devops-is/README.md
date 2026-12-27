# Day 1: What DevOps really is

Day 1 of 100 Days of AI DevOps. Video: [Day 1: What Is DevOps, Really?](https://www.youtube.com/watch?v=BRqziPzjgMw) (public 1 Jan 2027)
Previous: Day 0, The 2027 AI DevOps Roadmap (00-start-here/launch-2027-plan)
Next: Day 2, Linux in 10 minutes (day-002-linux-in-10-minutes)

## The idea in one line
DevOps is one team owning a change from the order ticket (commit) to the
customer's table (production) and back (feedback), with a pipeline that
refuses to serve a dish that fails the tasting (tests).

## What's here
| File | Kitchen station |
| --- | --- |
| app.py | the dish: a restaurant bill calculator (5% GST) |
| test_app.py | the tasting: 3 checks on the bill |
| pipeline.sh | the kitchen line: check -> test -> build -> deploy |
| ../.github/workflows/day-001-pipeline.yml | the same line on GitHub Actions |

## Run it (about 2 minutes)
Needs Git and Python 3.10 or newer. No cloud account. Cost: 0.

    cd day-001-what-devops-is
    ./pipeline.sh        # Windows without WSL: bash pipeline.sh

You should see PIPELINE PASSED and a bill of Rs 210.0.

## Break it on purpose
1. In app.py change GST_RATE = 0.05 to GST_RATE = 0.50
2. Run ./pipeline.sh again: the test fails and nothing is deployed.
3. Undo: git restore app.py, then run it once more.

## Clean up
    rm -rf dist served

## Homework
Comment "Day 1" under the video: in your work today, who are the cooks and
who are the waiters?

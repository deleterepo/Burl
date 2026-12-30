The scanner from [bdu](https://github.com/anomalyco/blood/tree/v0.0.27/apps/bdu) (MIT, see LICENSE).

Burl uses only the files that walk the disk and build the tree. Anything changed from the original is
listed here:

- `support.blood` gathers the few helpers these files need from `fmt.blood` and `report.blood`
- `scan.blood` and `scan/walk.blood` can also count what's found in a few chosen folders
  (`SlowProgress.watch`), for the scan's rings

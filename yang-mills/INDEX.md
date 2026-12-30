# Yang–Mills research index

[Ranked findings and frontier comparisons](README.md) · [Reproduction guide](CHECKS.md) · [Latest evidence table](formal/1584/backfill.csv)

## How to read this collection

The numbered series included here runs continuously from [§338](papers/338.pdf) through [§1584](notes/spin/Yang-Mills-1573-1584.md). Section numbers track the research sequence. A section may contain a proposed proof, a failed approach, a correction or a diagnostic. Later corrections take precedence over earlier summaries.

The [early notes](early/Yang-Mills-XXXIII-XXXIX.md), [verification files](early/verification/) and [research ledger through §79](early/Yang-Mills-Wyatt-Ledger.md) provide background. This collection does not cover every earlier section. It omits private discussions, planning files, compiled caches and nested copies of older archives.

Historical drafts retain their original headers, status descriptions and filenames in the text. Some still say “private draft” or refer to earlier ZIP archives. The research is shared here for review. In the source packages, earlier volumes once bundled as nested input directories are available separately under their own section ranges.

| Reading path | First stop | Follow-up |
| --- | --- | --- |
| Plaquette correlations | [XIV, pp. 92–95](papers/463-476.pdf#page=92) | [P24–P26](papers/463-476/point.tex) and [G1](papers/463-476/notes.tex) |
| Multiplicity | [XIV, pp. 66–82](papers/463-476.pdf#page=66) and [XXII](papers/552-564.pdf) | [XXIII](papers/565-577.pdf) with [XXIV, p. 86](papers/578-595.pdf#page=86) |
| Strong coupling | [§§731–766](notes/coupling/Yang-Mills-731-766.md) and [pinned comparison](notes/coupling/Pinned-767-790.md) | [Rational replay](checks/coupling/Wilson-Pinned-Check.py) |
| Finite boxes | [§1233](notes/boxes/Yang-Mills-1231-1236.md) | [Transfer hypotheses](formal/1236/YMTraceBoxLaw.lean) and [propagation theorem](formal/1236/YMPeriod.lean#L72-L75) |
| Spin labels and elimination | [§§1525–1536](notes/spin/Yang-Mills-1525-1536.md) and [§§1561–1572](notes/spin/Yang-Mills-1561-1572.md) | [§§1575–1580](notes/spin/Yang-Mills-1573-1584.md) |
| Four slices | [§1507](notes/spin/Yang-Mills-1501-1512.md) and [§1569](notes/spin/Yang-Mills-1561-1572.md) | [§§1581–1582](notes/spin/Yang-Mills-1573-1584.md) and [scalar checks](formal/1584/E1584.lean) |

## Manuscripts

The [eight-color comparison](papers/338.pdf) precedes the 32 source packages below. Each link opens the package with its build instructions. The four main weak-coupling volumes also have PDF reading copies.

| Sections | Subject | PDF |
| --- | --- | --- |
| [339–340](papers/339-340/) | Fixed torus and finite-window synthesis |  |
| [341–345](papers/341-345/) | Wilson windows and the spectrum seen by local observables |  |
| [346–350](papers/346-350/) | Wilson bridges and the zero mode |  |
| [351–356](papers/351-356/) | Periodic Wilson time and the mass-gap test |  |
| [357–363](papers/357-363/) | A local Wilson probe after repeated sweeps |  |
| [364–371](papers/364-371/) | Wilson time and local resampling |  |
| [372–379](papers/372-379/) | Three Wilson intervals and the periodic vacuum |  |
| [380–387](papers/380-387/) | Weighted Wilson bridges and the thermal trace |  |
| [388–396](papers/388-396/) | From short Wilson bridges to physical fields |  |
| [397–405](papers/397-405/) | Which Wilson correlations must survive projection? |  |
| [406–414](papers/406-414/) | What a bounded Wilson reading can detect |  |
| [415–423](papers/415-423/) | Which Wilson boundaries matter? |  |
| [424–432](papers/424-432/) | What survives a Wilson block update? |  |
| [433–441](papers/433-441/) | What does a Wilson boundary forget? |  |
| [442–451](papers/442-451/) | Can a Wilson field preserve one bit? |  |
| [452–462](papers/452-462/) | What survives a change of boundary? |  |
| [463–476](papers/463-476/) | XIV · Which Wilson modes survive a growing scale? | [Read](papers/463-476.pdf) |
| [477–489](papers/477-489/) | XV · An exact sparse representation of Wilson time |  |
| [490–503](papers/490-503/) | XVI · Finite records and persistent Wilson modes |  |
| [504–513](papers/504-513/) | XVII · Collective observations of the Wilson field |  |
| [514–523](papers/514-523/) | XVIII · Moments of Wilson arrays |  |
| [524–533](papers/524-533/) | XIX · Wilson response and action fluctuations |  |
| [534–543](papers/534-543/) | XX · Local fluctuations and collective response |  |
| [544–551](papers/544-551/) | XXI · Boundary records and the uniform spatial mode |  |
| [552–564](papers/552-564/) | XXII · Reflection and the multiplicity of Wilson states | [Read](papers/552-564.pdf) |
| [565–577](papers/565-577/) | XXIII · Measuring narrow bands in Wilson theory | [Read](papers/565-577.pdf) |
| [578–595](papers/578-595/) | XXIV · What survives a change of Wilson scale? | [Read](papers/578-595.pdf) |
| [596–609](papers/596-609/) | XXV · Recovering charge at a fixed grid ratio |  |
| [610–619](papers/610-619/) | XXVI · Recovering Wilson charge as the grid grows |  |
| [620–629](papers/620-629/) | XXVII · Relative accuracy across Wilson scales |  |
| [630–639](papers/630-639/) | What the second Wilson boundary reveals |  |
| [640–649](papers/640-649/) | Which fluctuation crosses the boundary? |  |

## Numbered research notes

Two notes start at §767. The [pinned note](notes/coupling/Pinned-767-790.md) is the source for the 0.613 calculation. The [parallel note](notes/coupling/Yang-Mills-767-826.md) covers a different set of questions, including the unit-coupling estimates. Use the filename as well as the section number when referring to either.

The code in [checks](checks/) accompanies the earlier numerical work. The [formal](formal/) directories are named by the last section of a verification round. Some refer to earlier modules. See [CHECKS.md](CHECKS.md) for the distinction between replayed checks, saved reports and unreviewed sources.

### Coupling and pinned estimates

| Sections | Research note |
| --- | --- |
| [650–653](notes/coupling/Yang-Mills-650-653.md) | When spatial averaging runs out of room |
| [654–669](notes/coupling/Yang-Mills-654-669.md) | A smaller box threshold and a test on physical observations |
| [670–674](notes/coupling/Yang-Mills-670-674.md) | Which physical readings can escape the eight erasures? |
| [675–681](notes/coupling/Yang-Mills-675-681.md) | A sharper two-link estimate and recovery of nonlinear readings |
| [682–689](notes/coupling/Yang-Mills-682-689.md) | Separating vacuum detail from the box gap |
| [690–696](notes/coupling/Yang-Mills-690-696.md) | How often can a Wilson box fail? |
| [697–704](notes/coupling/Yang-Mills-697-704.md) | When the trace is too small to use |
| [705–712](notes/coupling/Yang-Mills-705-712.md) | From a conditional boundary sweep to one reference law |
| [713–720](notes/coupling/Yang-Mills-713-720.md) | A four-link comparison for the Wilson heat bath |
| [721–730](notes/coupling/Yang-Mills-721-730.md) | Collective correlations across Wilson time layers |
| [731–766](notes/coupling/Yang-Mills-731-766.md) | Compatible Wilson fields and physical observations |
| [767–790 (pinned)](notes/coupling/Pinned-767-790.md) | Pinned heat-bath estimates and short bridges |
| [767–826](notes/coupling/Yang-Mills-767-826.md) | Wilson fields, prediction and strip estimates |

### Transfer and charge estimates

| Sections | Research note |
| --- | --- |
| [827–832](notes/transfer/Yang-Mills-827-832.md) | Wilson charges and two distant time layers |
| [833–838](notes/transfer/Yang-Mills-833-838.md) | Temporal filters for two Wilson seams |
| [839–844](notes/transfer/Yang-Mills-839-844.md) | Learning a reflected Wilson prediction and testing a swap |
| [845](notes/transfer/Yang-Mills-845.md) | Which information does a temporal layer erase? |
| [846–852](notes/transfer/Yang-Mills-846-852.md) | Removing shared records from the Wilson prediction test |
| [853–859](notes/transfer/Yang-Mills-853-859.md) | Local residuals and shared signals |
| [860–866](notes/transfer/Yang-Mills-860-866.md) | What the linear tests miss |
| [867–873](notes/transfer/Yang-Mills-867-873.md) | Quadratic plaquettes and winding holonomies |
| [874–880](notes/transfer/Yang-Mills-874-880.md) | Joint holonomy tests and seam ordering |
| [881–887](notes/transfer/Yang-Mills-881-887.md) | Reverse prediction and the limit of coarse capture |
| [888–894](notes/transfer/Yang-Mills-888-894.md) | Finite reverse probes at exponential accuracy |
| [895–901](notes/transfer/Yang-Mills-895-901.md) | Two-sided gradient estimates on a reflected bridge |
| [902–908](notes/transfer/Yang-Mills-902-908.md) | Ordered spatial divergence and finite correction |
| [909–915](notes/transfer/Yang-Mills-909-915.md) | Optimizing the ordered lift without exact inversion |
| [916–922](notes/transfer/Yang-Mills-916-922.md) | Conditional cancellation and the optimal divergence test |
| [923–929](notes/transfer/Yang-Mills-923-929.md) | Transport between low-frequency subspaces |
| [930–936](notes/transfer/Yang-Mills-930-936.md) | Persistent predictions force stable threshold events |
| [937–943](notes/transfer/Yang-Mills-937-943.md) | Posterior boundaries, color refresh and gauge averaging |
| [944–950](notes/transfer/Yang-Mills-944-950.md) | Conditional refresh and worst-case posterior oscillation |
| [951–957](notes/transfer/Yang-Mills-951-957.md) | Repeated sweeps and temporal fields |
| [958–964](notes/transfer/Yang-Mills-958-964.md) | What the posterior detects |
| [965–971](notes/transfer/Yang-Mills-965-971.md) | Endpoint discrepancy and averaging over temporal gauges |
| [972–978](notes/transfer/Yang-Mills-972-978.md) | Integrating both gauge colors |
| [979–985](notes/transfer/Yang-Mills-979-985.md) | From eight block histories to six pinned link updates |
| [986–992](notes/transfer/Yang-Mills-986-992.md) | Six updates and a strong-coupling estimate |
| [993–999](notes/transfer/Yang-Mills-993-999.md) | Two unused links in a plaquette |
| [1000–1006](notes/transfer/Yang-Mills-1000-1006.md) | Joint plaquette errors and weighted time decay |
| [1007–1013](notes/transfer/Yang-Mills-1007-1013.md) | Opposite links and temporal derivatives |
| [1014–1020](notes/transfer/Yang-Mills-1014-1020.md) | Two-link fluctuations |
| [1021–1027](notes/transfer/Yang-Mills-1021-1027.md) | Concentration near negative holonomy |
| [1028–1034](notes/transfer/Yang-Mills-1028-1034.md) | A derivative budget with two cases |
| [1035–1041](notes/transfer/Yang-Mills-1035-1041.md) | Conditional field strength and paired time gradients |
| [1042–1055](notes/transfer/Yang-Mills-1042-1055.md) | Averaging two exterior fields |
| [1056–1062](notes/transfer/Yang-Mills-1056-1062.md) | Conditional deviation near the worst mean |
| [1063–1069](notes/transfer/Yang-Mills-1063-1069.md) | Variance and opposite-link error |
| [1070–1076](notes/transfer/Yang-Mills-1070-1076.md) | Verification, alignment and scale transitions |

### Scale transitions and finite boxes

| Sections | Research note |
| --- | --- |
| [1077–1083](notes/boxes/Yang-Mills-1077-1083.md) | A joint estimate across scales |
| [1084–1090](notes/boxes/Yang-Mills-1084-1090.md) | Center symmetry and the joint replica test |
| [1091–1097](notes/boxes/Yang-Mills-1091-1097.md) | Which center-even loops suffice? |
| [1098–1104](notes/boxes/Yang-Mills-1098-1104.md) | One bound for all polynomial degrees |
| [1105–1111](notes/boxes/Yang-Mills-1105-1111.md) | Volume-independent prediction by direct variance |
| [1112–1118](notes/boxes/Yang-Mills-1112-1118.md) | A pinned boundary paid for by the missing bond |
| [1119–1125](notes/boxes/Yang-Mills-1119-1125.md) | Keep the smaller field in two spatial estimates |
| [1126–1132](notes/boxes/Yang-Mills-1126-1132.md) | Localizing the shifted field |
| [1133–1139](notes/boxes/Yang-Mills-1133-1139.md) | Temporal pairs and continuous integration |
| [1140–1146](notes/boxes/Yang-Mills-1140-1146.md) | Finite Wilson probability |
| [1147–1153](notes/boxes/Yang-Mills-1147-1153.md) | Finite Wilson response |
| [1154–1160](notes/boxes/Yang-Mills-1154-1160.md) | Local response and gauge symmetry |
| [1161–1167](notes/boxes/Yang-Mills-1161-1167.md) | Single-link influence |
| [1168–1174](notes/boxes/Yang-Mills-1168-1174.md) | Comparing frozen-link laws |
| [1175–1181](notes/boxes/Yang-Mills-1175-1181.md) | Testing the single-link obstruction |
| [1182–1188](notes/boxes/Yang-Mills-1182-1188.md) | What the loop Gram matrix can certify |
| [1189–1195](notes/boxes/Yang-Mills-1189-1195.md) | Two loops on an open slab |
| [1196–1202](notes/boxes/Yang-Mills-1196-1202.md) | Overlapping patch estimates |
| [1203–1209](notes/boxes/Yang-Mills-1203-1209.md) | Pair costs and signed plaquette tests |
| [1210–1216](notes/boxes/Yang-Mills-1210-1216.md) | A test for signed local interactions |
| [1217–1223](notes/boxes/Yang-Mills-1217-1223.md) | Exact compatibility for finite Wilson residuals |
| [1224–1230](notes/boxes/Yang-Mills-1224-1230.md) | Finite Wilson estimates and the remaining correlations |
| [1231–1236](notes/boxes/Yang-Mills-1231-1236.md) | From a finite box to a conditional continuum gap |
| [1237–1242](notes/boxes/Yang-Mills-1237-1242.md) | Reading a selected vacuum phase from finite Wilson measurements |

### Finite representatives and spectral reductions

| Sections | Research note |
| --- | --- |
| [1243–1248](notes/reduction/Yang-Mills-1243-1248.md) | What the finite representatives must preserve |
| [1249–1254](notes/reduction/Yang-Mills-1249-1254.md) | Two physical cuts and a parity correction |
| [1255–1262](notes/reduction/Yang-Mills-1255-1262.md) | Joint estimates on a fixed family |
| [1263–1272](notes/reduction/Yang-Mills-1263-1272.md) | Which margins can the iteration reach? |
| [1273–1284](notes/reduction/Yang-Mills-1273-1284.md) | Which time comparisons suffice? |
| [1285–1296](notes/reduction/Yang-Mills-1285-1296.md) | Same-direction loss and sparse physical comparisons |
| [1297–1308](notes/reduction/Yang-Mills-1297-1308.md) | Finite loss and physical time comparisons |
| [1309–1320](notes/reduction/Yang-Mills-1309-1320.md) | What the plaquettes miss |
| [1321–1332](notes/reduction/Yang-Mills-1321-1332.md) | What rectangles add |
| [1333–1344](notes/reduction/Yang-Mills-1333-1344.md) | Overlap and decay |
| [1345–1356](notes/reduction/Yang-Mills-1345-1356.md) | One event surviving every refresh |
| [1357–1368](notes/reduction/Yang-Mills-1357-1368.md) | Which readings can store a persistent bit? |
| [1369–1380](notes/reduction/Yang-Mills-1369-1380.md) | Overlapping paths and the remaining cycles |
| [1381–1392](notes/reduction/Yang-Mills-1381-1392.md) | Repeated cycle removal and its obstruction |
| [1393–1404](notes/reduction/Yang-Mills-1393-1404.md) | Discarding microscopic information at positive time |
| [1405–1416](notes/reduction/Yang-Mills-1405-1416.md) | What must be retained when many links are deleted? |
| [1417–1428](notes/reduction/Yang-Mills-1417-1428.md) | From temporal records to a finite spatial test |
| [1429–1440](notes/reduction/Yang-Mills-1429-1440.md) | Recursive comparison without multiplying the losses |
| [1441–1452](notes/reduction/Yang-Mills-1441-1452.md) | A finite neutral-sector test |
| [1453–1464](notes/reduction/Yang-Mills-1453-1464.md) | What the measurements can detect |
| [1465–1476](notes/reduction/Yang-Mills-1465-1476.md) | What local detectors miss |
| [1477–1488](notes/reduction/Yang-Mills-1477-1488.md) | Which modes require separated measurements? |
| [1489–1500](notes/reduction/Yang-Mills-1489-1500.md) | Near alignment across interaction orders |

### Spin coordinates, elimination and four slices

| Sections | Research note |
| --- | --- |
| [1501–1512](notes/spin/Yang-Mills-1501-1512.md) | When conditional refinement improves the estimate |
| [1513–1524](notes/spin/Yang-Mills-1513-1524.md) | Conditional refinement on the rational slow-mode dictionary |
| [1525–1536](notes/spin/Yang-Mills-1525-1536.md) | Eliminating high spin sectors with a cumulative error bound |
| [1537–1548](notes/spin/Yang-Mills-1537-1548.md) | Spatial elimination and the first interacting correction |
| [1549–1560](notes/spin/Yang-Mills-1549-1560.md) | Subtracting the vacuum in spatial elimination |
| [1561–1572](notes/spin/Yang-Mills-1561-1572.md) | Boundary cancellation and depth-independent Schur control |
| [1573–1584](notes/spin/Yang-Mills-1573-1584.md) | Weighted locality and the remaining spin window |

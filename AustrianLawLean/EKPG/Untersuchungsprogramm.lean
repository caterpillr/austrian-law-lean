import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Eltern-Kind-Pass: Untersuchungsprogramm, Zeitfenster und Weitergewährung des Kinderbetreuungsgeldes (§ 2 EKPG, EKPUV)

Quellen (RIS, geltende Fassung vom 13. Dezember 2026, Anlage A und § 3 Abs 1 bis 4 EKPUV abgerufen am 26. Dezember 2026,
CC BY 4.0):

* **eEltern-Kind-Pass-Gesetz (EKPG)**, BGBl. I Nr. 82/2023, zuletzt BGBl. I Nr. 62/2026, Gesetzesnummer 20012320;
  § 2 (`NOR40274994`, in Kraft seit 1. 10. 2026).
* **Eltern-Kind-Pass-Untersuchungsprogramm-Verordnung (EKPUV)**, BGBl. II Nr. 241/2026 und 287/2026, Gesetzesnummer
  20013273, in Kraft seit 1. Oktober 2026: § 2 (`NOR40280442`), § 3 (`NOR40280443`), § 4 (`NOR40280444`), § 5
  (`NOR40280445`), § 6 (`NOR40280446`), § 7 (`NOR40280447`), § 8 (`NOR40280448`), § 9 (`NOR40280449`), § 10
  (`NOR40280450`), § 11 (`NOR40280451`), § 12 (`NOR40280452`), § 13 (`NOR40281001`), § 14 (`NOR40280454`), § 15 (`NOR40280455`), § 16
  (`NOR40281002`), Anlage A (`NOR40280457`). § 1 EKPUV (Zielbestimmung: Grundbetreuung und Beratung der Schwangeren und des Kindes) ist eine
  reine Programmnorm ohne Rechtsfolge und nicht modelliert.

Zitate:
* **§ 2 Abs 2 EKPG:** „Die Verordnung hat den Umfang, die Art und den Zeitpunkt der ärztlichen Untersuchungen und der
  Hebammenberatungen der Schwangeren und des Kindes bis zur Vollendung des 62. Lebensmonats festzulegen.“
* **§ 2 EKPUV:** „Die zur Weitergewährung des Kinderbetreuungsgeldes gemäß Kinderbetreuungsgeldgesetz (KBGG), BGBl. I
  Nr. 103/2001 idgF, in voller Höhe gemäß § 2 Abs. 1 und 2 EKPG erforderlichen ärztlichen Untersuchungen haben, sofern
  § 9 Abs. 2 und 3 nichts anderes bestimmt, aus fünf ärztlichen Untersuchungen der Schwangeren gemäß § 3 Abs. 2 bis 6
  und fünf ärztlichen Untersuchungen des Kindes gemäß § 10 Abs. 2 bis 6 zu bestehen. Alle weiteren in dieser Verordnung
  genannten Untersuchungen, Gespräche und Beratungen sind freiwilliger Natur und haben daher für die Weitergewährung
  des Kinderbetreuungsgeldes außer Betracht zu bleiben.“
* **§ 3 EKPUV:** „(1) Während der Schwangerschaft sind fünf ärztliche Untersuchungen der Schwangeren gemäß Anlage A
  vorzunehmen. (2) Die erste Untersuchung ist bis zum Ende der 16. Schwangerschaftswoche vorzunehmen und hat eine
  labormedizinische Untersuchung gemäß Anlage A zu umfassen. (3) Die zweite
  Untersuchung ist ab der 18. bis spätestens in der 22. Schwangerschaftswoche vorzunehmen. (4) Die dritte Untersuchung
  ist ab der 24. bis spätestens in der 28. Schwangerschaftswoche vorzunehmen und hat eine labormedizinische Untersuchung
  gemäß Anlage A zu umfassen. (5) Die vierte Untersuchung ist ab der
  30. bis spätestens in der 34. Schwangerschaftswoche vorzunehmen. (6) Die fünfte Untersuchung ist ab der 35. bis
  spätestens in der 38. Schwangerschaftswoche vorzunehmen.“
* **Anlage A EKPUV** nennt unter den Schwangerenuntersuchungen zwei labormedizinische Untersuchungen: die erste „(bis
  SSW 16)“, die zweite „(SSW 24 bis 28)“.
* **§ 4 EKPUV (Ultraschall, vorgesehen):** erste ab der 8. bis spätestens in der 16., zweite ab der 18. bis 22., dritte
  ab der 30. bis 34., vierte ab der 35. bis spätestens in der 38. Schwangerschaftswoche.
* **§ 5, § 6 EKPUV:** „Ab der 14. bis spätestens in der 20. Schwangerschaftswoche ist eine allgemein- und
  familienmedizinische Untersuchung […]“ bzw. „ein Gesundheitsgespräch […] vorgesehen.“ Für beide gilt: „kann erst nach
  Durchführung einer ärztlichen Untersuchung der Schwangeren gemäß § 3 Abs. 2 […] erfolgen“.
* **§ 7 EKPUV:** erste Hebammenberatung ab der 14. bis spätestens in der 20., weitere „ab der 24. bis spätestens in der
  34. Schwangerschaftswoche“.
* **§ 8 EKPUV:** „Ab ärztlich festgestellter Schwangerschaft bis zur Vollendung des ersten Lebensjahres des Kindes ist eine
  Beratung gemäß Anlage A durch eine Familienberatungsstelle gemäß Familienberatungsförderungsgesetz, BGBl. Nr. 80/1974,
  vorgesehen.“
* **§ 9 EKPUV:** „(1) Eine Überschreitung der in § 3 Abs. 2 bis 6 angeführten Untersuchungstermine hat zur
  Weitergewährung des Kinderbetreuungsgeldes in voller Höhe außer Betracht zu bleiben, wenn sie aus einem von der
  Schwangeren nicht zu vertretenden Grund erfolgt (§§ 7 Abs. 3 Z 1 und 24c Abs. 2 Z 1 KBGG). (2) War die
  Schwangerschaft trotz ärztlicher Untersuchung erst nach der 20. Schwangerschaftswoche feststellbar, oder kann die
  Schwangere glaubhaft machen, dass für sie kein Anlass zu einer solchen Untersuchung bestand, auf Grund deren sie
  Kenntnis von ihrer Schwangerschaft erhalten hätte können, genügt für die Weitergewährung des Kinderbetreuungsgeldes in
  voller Höhe die Vornahme der ab dem Zeitpunkt der Feststellung der Schwangerschaft vorgesehenen Untersuchungen der
  Schwangeren gemäß § 3 Abs. 2 bis 6, die in Anlage A genannten labormedizinischen Untersuchungen und die Untersuchungen
  des Kindes gemäß § 10 Abs. 2 bis 6. (3) Falls die Geburt vor dem in § 3 Abs. 4, 5 oder 6 angeführten Untersuchungstermin
  erfolgt, genügt für die Weitergewährung des Kinderbetreuungsgeldes in voller Höhe die Vornahme der bis zur Geburt
  vorgesehenen Untersuchungen sowie der Untersuchungen des Kindes gemäß § 10 Abs. 2 bis 6.“
* **§ 10 EKPUV:** „(1) In den ersten vierzehn Lebensmonaten sind fünf ärztliche Untersuchungen des Kindes gemäß Anlage B
  vorzunehmen. (2) Die erste Untersuchung ist in der ersten Lebenswoche vorzunehmen. (3) Die zweite Untersuchung ist ab
  der 4. bis spätestens in der 7. Lebenswoche vorzunehmen. […] (4) Die dritte Untersuchung ist ab dem 3. bis spätestens im
  5. Lebensmonat vorzunehmen. (5) Die vierte Untersuchung ist ab dem 7. bis spätestens im 9. Lebensmonat vorzunehmen.
  […] (6) Die fünfte Untersuchung ist ab dem 10. bis spätestens im 14. Lebensmonat vorzunehmen. […]“
* **§ 11 EKPUV:** „Eine Überschreitung der in § 10 Abs. 2 bis 6 festgelegten Untersuchungstermine hat zur Weitergewährung
  des Kinderbetreuungsgeldes in voller Höhe außer Betracht zu bleiben, wenn sie aus einem von den Eltern nicht zu
  vertretenden Grund erfolgt (§§ 7 Abs. 3 Z 1 und 24c Abs. 2 Z 1 KBGG).“
* **§ 12 EKPUV:** „(1) Bis zum 62. Lebensmonat sind vier weitere ärztliche Untersuchungen des Kindes gemäß Anlage B
  vorgesehen. (2) Die sechste Untersuchung ist ab dem 22. bis spätestens im 26. Lebensmonat vorgesehen. (3) Die siebente
  […] ab dem 34. bis spätestens im 38. […] (4) Die achte […] ab dem 46. bis spätestens im 50. […] (5) Die neunte […] ab
  dem 58. bis spätestens im 62. Lebensmonat vorgesehen. (6) Diese Untersuchungen sind nicht Voraussetzung für die
  Weitergewährung des Kinderbetreuungsgeldes in voller Höhe.“
* **§ 13, § 14, § 15 EKPUV:** Hörscreening „in der ersten bis spätestens in der 4. Lebenswoche“ in einer Krankenanstalt;
  Hüftultraschall „in der ersten Lebenswoche des Kindes sowie ab der 6. bis spätestens in der 8. Lebenswoche“; augenfachärztliche
  Untersuchung „ab dem 22. bis spätestens im 36. Lebensmonat“.
* **§ 16 Abs 1 EKPUV:** „Diese Verordnung tritt mit 1. Oktober 2026 in Kraft und ist auf Schwangerschaften und Geburten
  nach dem 30. September 2026 anzuwenden. Diese Verordnung ist auch für Schwangere und Kinder anzuwenden, die bis zu
  diesem Zeitpunkt vom Anwendungsbereich der Mutter-Kind-Pass-Verordnung 2002 (MuKiPassV), BGBl. II Nr. 470/2001,
  erfasst waren. Gleichzeitig tritt die Mutter-Kind-Pass-Verordnung 2002 außer Kraft.“

## Rechtsprechung

Abgefragt (RIS, Justiz, 13. 12. 2026): `ris.py judikatur "KBGG §7"` (5 Rechtssätze, Texte gelesen) und `ris.py judikatur
"EKPG"` (0 Treffer; das Gesetz gilt erst seit 1. 10. 2026). Die Rechtssätze betreffen die Mutter-Kind-Pass-Verordnung 2002
und § 7 KBGG; sie sind **Quelle, nicht Beleg für die neue Verordnung** (die EKPUV hat dieselbe Verweisung auf § 7 Abs 3 Z 1
KBGG und § 24c Abs 2 Z 1 KBGG, § 9 Abs 1 und § 11 EKPUV; die Übertragung ist eine Anwendung).

* **OGH RS0130213** (u. a. 10ObS45/15p; `ECLI:AT:OGH0002:2015:RS0130213`): »Die Frage, ob der das Kinderbetreuungsgeld
  beziehende Elternteil das Überschreiten der verordneten Untersuchungstermine zu vertreten hat, hängt von den Umständen
  des Einzelfalls ab (hier: allgemeines Ansteckungsrisiko bei einer Grippewelle im Warteraum eines Kinderfacharztes nicht
  ausreichend).« Deshalb ist „nicht zu vertreten“ im Modell eine **Wertung** (Eingabe, Voreinstellung offen), nie eine
  Tatsache.
* **OGH RS0133739** (10ObS58/21h; `ECLI:AT:OGH0002:2021:RS0133739`): »Die außerhalb der Zurechnungssphäre der Eltern
  liegenden Hinderungsgründe gemäß § 7 Abs 3 Z 1 KBGG müssen innerhalb der in § 7 Abs 2 KBGG angeführten Nachweisfrist
  zum Tragen kommen.« Die Nachweisfristen des § 7 Abs 2 KBGG sind hier nicht modelliert (siehe unten).
* **OGH RS0134872** (10ObS31/24t; `ECLI:AT:OGH0002:2024:RS0134872`) und **RS0133136** (10ObS136/19a, Vergleichbarkeit von
  Untersuchungssystemen anderer Mitgliedstaaten): nicht modelliert.

## Lesarten und Annahmen des Modells

* **Schwangerschaftswochen** sind im Modell die Ordnungszahlen 1, 2, 3 … (die Verordnung sagt nicht, ob „SSW“ nach der
  Zählweise der Frauenheilkunde „vollendete Wochen plus 1“ ist). Die Untergrenze der ersten Untersuchung („bis zum Ende der
  16. Schwangerschaftswoche“) steht im Text nicht; das Modell setzt 1 (Lesart).
* **Lebenswoche `n`** (Lesart): die Tage `7 (n-1)` bis `7 n - 1` nach dem Geburtstag (Geburtstag = Tag 0); **Lebensmonat `n`**
  (Lesart nach § 902 Abs 2 ABGB, wie in `Datum.plusMonate` mit Klemmregel): vom Tag `Geburtsdatum + (n-1) Monate` bis zum Vortag
  von `Geburtsdatum + n Monate`. Die Verordnung definiert beides nicht.
* **Erforderlich** ist eine Untersuchung für die Weitergewährung nur im Rahmen der fünf plus fünf Untersuchungen (§ 2 EKPUV);
  alle anderen sind freiwillig und gehen in `kbgErfuellt` nicht ein (`freiwillige_nicht_pflicht`).
* **§ 9 Abs 2 (Lesart der „ab dem Zeitpunkt der Feststellung der Schwangerschaft vorgesehenen“ Untersuchungen):** eine
  Untersuchung ist ab der Feststellung vorgesehen, wenn ihr Fenster nicht vor der Feststellungswoche geendet hat. **§ 9 Abs 3 (Lesart):** liegt die Geburt vor
  dem Beginn des Fensters, ist die Untersuchung nicht mehr erforderlich; liegt sie nach dem Ende, ist sie erforderlich;
  liegt sie im Fenster, bleibt es **offen**, ob „Untersuchungstermin“ den Beginn oder das Ende des Fensters meint
  (`geburt_grenzen_dritte`).
* **§ 9 Abs 2, zwei Alternativen:** Die Voraussetzung hat zwei getrennte Merkmale: „erst nach der 20. Schwangerschaftswoche
  feststellbar“ (`Verlauf.spaetFeststellbar`, Wertung; zusammen mit der Tatsache `festgestelltInWoche`: Wer in der 20. Woche oder
  früher festgestellt wurde, bei dem war die Schwangerschaft nicht erst später feststellbar, das ist `nein` und kein Eingabewert)
  und „glaubhaft machen, dass für sie kein Anlass zu einer solchen Untersuchung bestand“ (`Verlauf.keinAnlassGlaubhaft`, Wertung). Die Voraussetzung ist das „oder“
  beider (`Verlauf.abs2Voraussetzung`, `abs2_alternativen`).
* **Labormedizinische Untersuchungen (§ 3 Abs 2 und 4, § 9 Abs 2 EKPUV):** Sie gehören zur ersten und zur dritten
  Schwangerenuntersuchung und sind mit ihnen rechtzeitig vorzunehmen. § 9 Abs 2 nennt sie bei später Feststellung eigens neben
  den „ab dem Zeitpunkt der Feststellung“ vorgesehenen Untersuchungen. Das Modell führt sie deshalb als eigene Tatsachen. Die
  **erste** verlangt es immer, auch wenn die erste Schwangerenuntersuchung nach § 9 Abs 2 nicht mehr nachzuholen ist
  (**Lesart**: „die in Anlage A genannten“ sind nicht auf die ab der Feststellung vorgesehenen beschränkt; Gegenlesart: Die erste
  Laboruntersuchung gehört nach § 3 Abs 2 zur ersten Untersuchung und entfiele mit ihr;
  `labor_bei_spaeter_feststellung`). Wann eine nachgeholte Laboruntersuchung rechtzeitig ist, sagt die Verordnung nicht; das
  Modell lässt dann jede Vornahme genügen (**Lesart**). Die **zweite** entfällt nur dort, wo die Geburt nach § 9 Abs 3 die
  dritte Untersuchung entfallen lässt (**Lesart**: Abs 3 nennt die Laboruntersuchungen nicht). Ein nicht zu vertretender Grund
  schadet nicht (§ 9 Abs 1 EKPUV, § 7 Abs 3 Z 1, § 24c Abs 2 Z 1 KBGG; Wertung, Voreinstellung offen).
* **§ 8 (Lesart):** „bis zur Vollendung des ersten Lebensjahres“ endet im Modell am Vortag des ersten Geburtstags; am ersten
  Geburtstag selbst ist es **offen**, ob die Vollendung schon zu Beginn dieses Tages eintritt (Konvention des Repos,
  `Datum.vollendetAmAnfang`) oder erst mit seinem Ablauf (`elternberatung_grenzen`). Vor der Feststellung der Schwangerschaft sieht
  § 8 die Beratung nicht vor.
* **Lebenswoche, Lebensmonat, Schwangerschaftswoche (Zählweisen):** In Lebenswochen zählt das Modell die Lebenstage ab dem
  Geburtstag als Tag 0 (die erste Lebenswoche reicht bis zum 7. Tag einschließlich). Zählte man eine Wochenfrist nach § 903 ABGB
  (der Geburtstag zählt nicht mit, die Woche endet am Tag mit dem Wochentag der Geburt), wäre bei einer Geburt am 15. März der
  22. März noch in der ersten Lebenswoche (`erste_kindesuntersuchung_grenze`: das Modell sagt dort `false`). Das Modell wählt die
  erste Zählung; wo es auf diesen einen Tag ankommt, gilt die Antwort nur in dieser Lesart, und die Fragen nennen sie. Ebenso
  ist die Zählung der Schwangerschaftswochen als Ordnungszahlen (nicht „vollendete Wochen“) eine Lesart.

## Befunde

* Die Fenster der fünf Schwangerenuntersuchungen, der vier Ultraschalluntersuchungen und der Kindesuntersuchungen 3 bis 9
  (in Lebensmonaten) sind paarweise getrennt und aufsteigend (`schwangere_fenster_getrennt`, `ultraschall_fenster_getrennt`,
  `kind_monatsfenster_getrennt`); die Reihenfolge der Lebenswochen-Fenster 1 und 2 gegen die Monate ist nur an Beispielen
  geprüft.
* Genau fünf plus fünf Untersuchungen sind Voraussetzung (`fuenf_plus_fuenf`); die 6. bis 9. Kindesuntersuchung sind es nicht
  (`freiwillige_nicht_pflicht`) und gehen in `kbgErfuellt` nicht ein (`kindGenuegt_freiwillig`, `beispiel_ja_ohne_k6_bis_k9`).
  Ultraschall, Allgemeinuntersuchung, Gesundheitsgespräch, Hebammenberatungen, Hörscreening, Hüftultraschall und
  Augenuntersuchung haben eigene Typen (`FreiwilligeSchwangerenleistung`, `FreiwilligeKindesleistung`) und kommen in
  `kbgErfuellt` nicht vor (Aufbau der Definition, kein Satz).
* **Feststehend schlägt offen:** liegt die Geburt vor der 24. Schwangerschaftswoche (also vor dem Fenster der dritten, vierten und fünften
  Untersuchung), sind diese nicht erforderlich (der Satz gilt für `g < 24`; für spätere Wochen vor dem Fenster der vierten oder
  fünften Untersuchung deckt ihn nur die Entscheidungsfunktion an Beispielen ab), auch wenn § 9 Abs 2 offen ist (`geburt_vor_fenster_entscheidet`); die Einzelprüfungen sind in der Wertung „nicht zu vertreten“ monoton
  (`schwangereGenuegt_monoton`, `kindGenuegt_monoton`).
* **Ohne erste Laboruntersuchung kein „ja“** (`labor_erste_unentbehrlich`, `labor_erste_offen`): Für jeden Verlauf, auch bei
  später Feststellung, ist die Voraussetzung nicht erfüllt, wenn die erste labormedizinische Untersuchung nicht rechtzeitig
  erfolgte und das zu vertreten ist; solange das offen ist, ist das Ergebnis nicht „ja“. Für die zweite gilt das, soweit sie
  nicht durch die Geburt entfällt (nur an Beispielen geprüft, `labor_zweite_grenzen`).
* Ob die Verordnung und das Untersuchungsprogramm überhaupt der Maßstab für das Kinderbetreuungsgeld sind (§ 16 Abs 1 EKPUV,
  § 50 Abs 38 KBGG), rechnet `EKPG/Geltung.lean`; `kbgErfuellt` prüft nur die Untersuchungen der EKPUV.
* Der dokumentierte Ausgang jeder Entscheidung wird in Beispielen erreicht (`beispiel_ja`, `beispiel_nein`, `beispiel_offen`).
* **Die Zahlen des Wortlauts sind festgehalten** (`schwangerenfenster_wortlaut`, `kindesfenster_wortlaut`; die Sätze sind ausgewiesen:
  sie entfalten die Definitionen und binden jede Zahl an den Wortlaut der §§ 3 bis 7, 10 und 12 bis 15).
* **Die beiden Alternativen des § 9 Abs 2 sind getrennt** (`abs2_alternativen`): Wer in der 20. Woche oder früher festgestellt
  wurde, erfüllt die erste Alternative feststehend nicht, gleich was als „späte Feststellbarkeit“ eingegeben wird.
* **§ 8 EKPUV (Elternberatung)** ist eine freiwillige Leistung mit eigenem Fenster von der Feststellung der Schwangerschaft bis
  zum ersten Geburtstag des Kindes (`elternberatung_grenzen`).

## Nicht modelliert

* @nicht-modelliert 20012320/p2/abs1: Verordnungsermächtigung und Pflicht, den Zugang zu einer eEKP-Anwendung bereitzustellen; die Verordnung ist die EKPUV (modelliert), die Anwendung ist keine Rechtsregel.
* @nicht-modelliert 20012320/p2/abs2/satz2: „können weitere Beratungsleistungen … vorgesehen werden“ ist eine Befugnis ohne eigene Rechtsfolge; was vorgesehen ist, steht in §§ 4 bis 8 und 13 bis 15 EKPUV (modelliert).
* @nicht-modelliert 20012320/p2/abs2/satz3: Bedachtnahme auf den Stand der Wissenschaft: Auslegungsmaßstab ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 20012320/p2/abs3: Gesundheitsdiensteanbieter (Ärztinnen und Ärzte, Hebammen, Krankenanstalten): Wer die Untersuchung durchführt, ändert die Fenster und die Weitergewährung nicht; das Modell führt keine Leistungserbringer.
* @nicht-modelliert 20013273/p10/abs3/satz2: Inhalt der zweiten Kindesuntersuchung (orthopädische Untersuchung gemäß Anlage B), nicht modelliert.
* @nicht-modelliert 20013273/p10/abs5/satz2: Inhalt der vierten Kindesuntersuchung (Hals-, Nasen- und Ohrenbereich gemäß Anlage B), nicht modelliert.
* @nicht-modelliert 20013273/p10/abs6/satz2: Inhalt der fünften Kindesuntersuchung (Augenuntersuchung gemäß Anlage B), nicht modelliert.
* @nicht-modelliert 20013273/p10/abs7: „Bedacht zu nehmen“ auf die Entwicklung des Kindes: Maßstab für den Inhalt der Untersuchung, nicht für Fenster oder Voraussetzung.
* @nicht-modelliert 20013273/p12/abs7: wie § 10 Abs 7 (Bedachtnahme auf die Entwicklung des Kindes), ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 20013273/p16/abs1/satz3: Außerkrafttreten der Mutter-Kind-Pass-Verordnung 2002, eine Folge für die alte Verordnung, nicht für dieses Modell.
* @nicht-modelliert 20013273/p16/abs2: Inkrafttreten der Fassung des § 13 BGBl. II Nr. 287/2026 am 1. Oktober 2026; das Modell kennt nur die geltende Fassung des § 13.
* Die Nachweisfristen und Rechtsfolgen des § 7 Abs 2 bis 4 und § 24c KBGG: `KBGG.ElternKindPass`, die Kürzung um
  1 300 Euro `KBGG.Kinderbetreuungsgeld`.
* Welche Einzelleistungen eine labormedizinische Untersuchung nach Anlage A umfassen muss (etwa der oGTT nur bei erhöhtem
  Risiko): Eingabe ist, ob sie rechtzeitig vorgenommen wurde. Ein Zeitfenster für eine nach § 9 Abs 2 nachgeholte Laboruntersuchung nennt
  die Verordnung nicht.
* Der Inhalt der Untersuchungen (Anlage A und B), die Leistungserbringer (§ 2 Abs 3 EKPG), Mehrlingsschwangerschaften,
  Hausgeburten und ausländische Untersuchungssysteme (RS0133136).
* Der Inhalt der Mutter-Kind-Pass-Verordnung 2002 (außer Kraft seit 1. 10. 2026).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 EKPG, §§ 2 bis 16 EKPUV (einschließlich § 8 und Anlage A), OGH RS0130213, RS0133739 | `schwangere_fenster_getrennt`, `fuenf_plus_fuenf`, `geburt_vor_fenster_entscheidet`, `abs2_alternativen`, `schwangereGenuegt_monoton`

namespace AustrianLawLean.EKPG.Untersuchungsprogramm

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zeitfenster -/

/-- Ein Zeitfenster in ganzen Einheiten (Schwangerschaftswochen, Lebenswochen oder Lebensmonate), beide Grenzen
    einschließlich (§ 3, § 10 EKPUV: „ab der … bis spätestens in der …“). -/
structure Fenster where
  /-- Erste Einheit, in der die Untersuchung vorgenommen werden kann. -/
  von : Nat
  /-- Letzte Einheit, in der sie vorgenommen werden kann. -/
  bis : Nat
  deriving DecidableEq, Repr

/-- Liegt die Einheit `n` im Fenster (beide Grenzen einschließlich)? -/
def Fenster.enthaelt (f : Fenster) (n : Nat) : Bool := f.von ≤ n && n ≤ f.bis

/-! ## Untersuchungen der Schwangeren -/

/-- Die fünf ärztlichen Untersuchungen der Schwangeren, die für die Weitergewährung erforderlich sind
    (§ 3 Abs 2 bis 6 EKPUV, § 2 EKPUV).
    @key 20013273/p3/abs1 -/
inductive Schwangerenuntersuchung where
  | erste | zweite | dritte | vierte | fuenfte
  deriving DecidableEq, Repr

open Schwangerenuntersuchung

/-- Alle fünf Schwangerenuntersuchungen in der Reihenfolge der Verordnung. -/
def alleSchwangerenuntersuchungen : List Schwangerenuntersuchung := [erste, zweite, dritte, vierte, fuenfte]

/-- § 3 Abs 2 bis 6 EKPUV: Fenster in Schwangerschaftswochen. Die Untergrenze 1 der ersten Untersuchung ist
    Lesart („bis zum Ende der 16. Schwangerschaftswoche“; `erste_schwangerenuntersuchung_grenze`). Die labormedizinischen
    Untersuchungen der Anlage A (Abs 2 und Abs 4) stehen in `laborErsteGenuegt` und `laborZweiteGenuegt`.
    @key 20013273/p3/abs2-6 -/
def Schwangerenuntersuchung.fenster : Schwangerenuntersuchung → Fenster
  | erste => ⟨1, 16⟩
  | zweite => ⟨18, 22⟩
  | dritte => ⟨24, 28⟩
  | vierte => ⟨30, 34⟩
  | fuenfte => ⟨35, 38⟩

/-- Weitere Leistungen für die Schwangere, die nur „vorgesehen“, aber freiwillig sind (§§ 4 bis 7 EKPUV): vier
    Ultraschalluntersuchungen, allgemein- und familienmedizinische Untersuchung, Gesundheitsgespräch und zwei Hebammenberatungen.
    @key 20013273/p4/abs1, 20013273/p5/t1/satz1, 20013273/p6/t1/satz1 -/
inductive FreiwilligeSchwangerenleistung where
  | ultraschall1 | ultraschall2 | ultraschall3 | ultraschall4
  | allgemeinmedizinisch | gesundheitsgespraech | hebamme1 | hebamme2
  deriving DecidableEq, Repr

open FreiwilligeSchwangerenleistung

/-- § 4 Abs 2 bis 5, § 5, § 6, § 7 EKPUV: Fenster der freiwilligen Leistungen in Schwangerschaftswochen.
    @key 20013273/p4/abs2-5, 20013273/p7/abs1/satz1, 20013273/p7/abs2 -/
def FreiwilligeSchwangerenleistung.fenster : FreiwilligeSchwangerenleistung → Fenster
  | ultraschall1 => ⟨8, 16⟩
  | ultraschall2 => ⟨18, 22⟩
  | ultraschall3 => ⟨30, 34⟩
  | ultraschall4 => ⟨35, 38⟩
  | allgemeinmedizinisch => ⟨14, 20⟩
  | gesundheitsgespraech => ⟨14, 20⟩
  | hebamme1 => ⟨14, 20⟩
  | hebamme2 => ⟨24, 34⟩

/-! ## Untersuchungen des Kindes -/

/-- Die Einheit, in der ein Fenster des Kindes angegeben ist: Lebenswochen oder Lebensmonate. -/
inductive Einheit where
  | lebenswoche | lebensmonat
  deriving DecidableEq, Repr

/-- Die neun ärztlichen Untersuchungen des Kindes (§ 10 und § 12 EKPUV); nur die ersten fünf sind
    Voraussetzung der Weitergewährung (§ 2 EKPUV, § 12 Abs 6 EKPUV).
    @key 20013273/p12/abs1 -/
inductive Kindesuntersuchung where
  | k1 | k2 | k3 | k4 | k5 | k6 | k7 | k8 | k9
  deriving DecidableEq, Repr

open Kindesuntersuchung

/-- Alle neun Kindesuntersuchungen in der Reihenfolge der Verordnung. -/
def alleKindesuntersuchungen : List Kindesuntersuchung := [k1, k2, k3, k4, k5, k6, k7, k8, k9]

/-- § 10 Abs 2 bis 6, § 12 Abs 2 bis 5 EKPUV: Einheit und Fenster der Kindesuntersuchungen.
    @key 20013273/p10/abs2, 20013273/p10/abs3/satz1, 20013273/p10/abs4, 20013273/p10/abs5/satz1, 20013273/p10/abs6/satz1, 20013273/p12/abs2-5 -/
def Kindesuntersuchung.fenster : Kindesuntersuchung → Einheit × Fenster
  | k1 => (.lebenswoche, ⟨1, 1⟩)
  | k2 => (.lebenswoche, ⟨4, 7⟩)
  | k3 => (.lebensmonat, ⟨3, 5⟩)
  | k4 => (.lebensmonat, ⟨7, 9⟩)
  | k5 => (.lebensmonat, ⟨10, 14⟩)
  | k6 => (.lebensmonat, ⟨22, 26⟩)
  | k7 => (.lebensmonat, ⟨34, 38⟩)
  | k8 => (.lebensmonat, ⟨46, 50⟩)
  | k9 => (.lebensmonat, ⟨58, 62⟩)

/-- § 2 EKPUV in Verbindung mit § 10 Abs 2 bis 6 und § 12 Abs 6 EKPUV: Die Untersuchungen 1 bis 5 sind für die
    Weitergewährung erforderlich, die Untersuchungen 6 bis 9 nicht.
    @key 20013273/p2/t1/satz2, 20013273/p12/abs6 -/
def Kindesuntersuchung.pflicht : Kindesuntersuchung → Bool
  | k1 | k2 | k3 | k4 | k5 => true
  | _ => false

/-- Weitere Leistungen für das Kind, die vorgesehen, aber freiwillig sind (§§ 13 bis 15 EKPUV): Hörscreening (in einer
    Krankenanstalt, der Ort ist nicht modelliert), zwei Hüftultraschalluntersuchungen und die augenfachärztliche Untersuchung. -/
inductive FreiwilligeKindesleistung where
  | hoerscreening | hueftultraschall1 | hueftultraschall2 | augenfacharzt
  deriving DecidableEq, Repr

open FreiwilligeKindesleistung

/-- § 13, § 14, § 15 EKPUV: Einheit und Fenster der freiwilligen Leistungen des Kindes.
    @key 20013273/p13/t1, 20013273/p14/t1, 20013273/p15/t1 -/
def FreiwilligeKindesleistung.fenster : FreiwilligeKindesleistung → Einheit × Fenster
  | hoerscreening => (.lebenswoche, ⟨1, 4⟩)
  | hueftultraschall1 => (.lebenswoche, ⟨1, 1⟩)
  | hueftultraschall2 => (.lebenswoche, ⟨6, 8⟩)
  | augenfacharzt => (.lebensmonat, ⟨22, 36⟩)

/-! ## Fenster als Kalendertage -/

/-- Erster Tag der Lebenswoche `n` (Lesart): der `7 (n-1)`-te Tag nach dem Geburtstag. -/
def lebenswocheBeginn (geb : Datum) (n : Nat) : Datum := Datum.plusTage geb (7 * (n - 1))

/-- Letzter Tag der Lebenswoche `n` (Lesart): der Tag `7 n - 1` nach dem Geburtstag. -/
def lebenswocheEnde (geb : Datum) (n : Nat) : Datum := Datum.plusTage geb (7 * n - 1)

/-- Erster Tag des Lebensmonats `n` (Lesart nach § 902 Abs 2 ABGB): `Geburtsdatum + (n-1)` Monate. -/
def lebensmonatBeginn (geb : Datum) (n : Nat) : Datum := Datum.plusMonate geb (n - 1)

/-- Letzter Tag des Lebensmonats `n` (Lesart): der Vortag von `Geburtsdatum + n` Monate. -/
def lebensmonatEnde (geb : Datum) (n : Nat) : Datum := Datum.vortag (Datum.plusMonate geb n)

/-- Erster Tag eines Fensters des Kindes mit der Geburt `geb`. -/
def fensterBeginn (geb : Datum) : Einheit × Fenster → Datum
  | (.lebenswoche, f) => lebenswocheBeginn geb f.von
  | (.lebensmonat, f) => lebensmonatBeginn geb f.von

/-- Letzter Tag eines Fensters des Kindes mit der Geburt `geb`. -/
def fensterEnde (geb : Datum) : Einheit × Fenster → Datum
  | (.lebenswoche, f) => lebenswocheEnde geb f.bis
  | (.lebensmonat, f) => lebensmonatEnde geb f.bis

/-- Liegt der Untersuchungstag `tag` im Zeitfenster `fe` des Kindes mit der Geburt `geb` (beide Grenzen
    einschließlich)? -/
def imFenster (geb : Datum) (fe : Einheit × Fenster) (tag : Datum) : Bool :=
  Datum.le (fensterBeginn geb fe) tag && Datum.le tag (fensterEnde geb fe)

/-! ## Sätze zu den Fenstern -/

/-- *Ausgewiesen* (entfaltet die Definitionen; hält die Zahlen des Wortlauts fest). § 3 Abs 2 bis 6, § 4 Abs 2 bis 5, § 5, § 6 und
    § 7 EKPUV: Jede Zahl der Fenster der Schwangerenuntersuchungen und der freiwilligen Leistungen für die Schwangere (Abs 2 „bis
    zum Ende der 16.“, also von 1 bis 16, ist Lesart zur Untergrenze). -/
theorem schwangerenfenster_wortlaut :
    erste.fenster = ⟨1, 16⟩ ∧ zweite.fenster = ⟨18, 22⟩ ∧ dritte.fenster = ⟨24, 28⟩ ∧ vierte.fenster = ⟨30, 34⟩ ∧
    fuenfte.fenster = ⟨35, 38⟩ ∧
    ultraschall1.fenster = ⟨8, 16⟩ ∧ ultraschall2.fenster = ⟨18, 22⟩ ∧ ultraschall3.fenster = ⟨30, 34⟩ ∧
    ultraschall4.fenster = ⟨35, 38⟩ ∧ allgemeinmedizinisch.fenster = ⟨14, 20⟩ ∧ gesundheitsgespraech.fenster = ⟨14, 20⟩ ∧
    hebamme1.fenster = ⟨14, 20⟩ ∧ hebamme2.fenster = ⟨24, 34⟩ := by
  decide

/-- *Ausgewiesen* (entfaltet die Definitionen; hält die Zahlen des Wortlauts fest). § 10 Abs 2 bis 6, § 12 Abs 2 bis 5, § 13, § 14
    und § 15 EKPUV: Einheit und Zahlen der Fenster der neun Kindesuntersuchungen und der vier freiwilligen Leistungen für das Kind. -/
theorem kindesfenster_wortlaut :
    k1.fenster = (.lebenswoche, ⟨1, 1⟩) ∧ k2.fenster = (.lebenswoche, ⟨4, 7⟩) ∧ k3.fenster = (.lebensmonat, ⟨3, 5⟩) ∧
    k4.fenster = (.lebensmonat, ⟨7, 9⟩) ∧ k5.fenster = (.lebensmonat, ⟨10, 14⟩) ∧ k6.fenster = (.lebensmonat, ⟨22, 26⟩) ∧
    k7.fenster = (.lebensmonat, ⟨34, 38⟩) ∧ k8.fenster = (.lebensmonat, ⟨46, 50⟩) ∧ k9.fenster = (.lebensmonat, ⟨58, 62⟩) ∧
    hoerscreening.fenster = (.lebenswoche, ⟨1, 4⟩) ∧ hueftultraschall1.fenster = (.lebenswoche, ⟨1, 1⟩) ∧
    hueftultraschall2.fenster = (.lebenswoche, ⟨6, 8⟩) ∧ augenfacharzt.fenster = (.lebensmonat, ⟨22, 36⟩) := by
  decide

/-- **Satz (Vollständigkeit der Listen, § 2 EKPUV):** `alleSchwangerenuntersuchungen` enthält jede der fünf, `alleKindesuntersuchungen`
    jede der neun Untersuchungen. -/
theorem listen_vollstaendig :
    alleSchwangerenuntersuchungen.length = 5 ∧ (∀ u : Schwangerenuntersuchung, u ∈ alleSchwangerenuntersuchungen) ∧
    alleKindesuntersuchungen.length = 9 ∧ (∀ u : Kindesuntersuchung, u ∈ alleKindesuntersuchungen) := by
  refine ⟨rfl, ?_, rfl, ?_⟩ <;> intro u <;> cases u <;> decide

/-- Grenzen der ersten Untersuchung beidseitig (§ 3 Abs 2 EKPUV „bis zum Ende der 16. Schwangerschaftswoche“): die 16. Woche ist noch
    im Fenster, die 17. nicht; die Untergrenze 1 ist Lesart (der Wortlaut nennt keine), eine 0. Woche gibt es nicht. -/
theorem erste_schwangerenuntersuchung_grenze :
    erste.fenster.enthaelt 0 = false ∧ erste.fenster.enthaelt 1 = true ∧
    erste.fenster.enthaelt 16 = true ∧ erste.fenster.enthaelt 17 = false := by
  decide

/-- **Satz (§ 3 EKPUV, in Schwangerschaftswochen):** Die Fenster der fünf Schwangerenuntersuchungen folgen
    aufeinander ohne Überschneidung (jedes endet vor dem Beginn des nächsten) und sind nicht leer. -/
theorem schwangere_fenster_getrennt :
    ((alleSchwangerenuntersuchungen.zip alleSchwangerenuntersuchungen.tail).all
      fun p => decide (p.1.fenster.bis < p.2.fenster.von)) = true ∧
    (alleSchwangerenuntersuchungen.all fun u => decide (u.fenster.von ≤ u.fenster.bis)) = true := by
  decide

/-- **Satz (§ 10 Abs 2 bis 6 EKPUV, § 12 EKPUV):** Die Lebensmonats-Fenster der Kindesuntersuchungen 3 bis 9 folgen
    aufeinander ohne Überschneidung; die Fenster 1 und 2 stehen in Lebenswochen (die Reihenfolge der Wochen gegen
    die Monate ist kalenderabhängig und nur an Beispielen geprüft, `beispiel_kind_fenster_ordnung`). -/
theorem kind_monatsfenster_getrennt :
    (([k3, k4, k5, k6, k7, k8, k9].zip [k4, k5, k6, k7, k8, k9]).all
      fun p => decide (p.1.fenster.2.bis < p.2.fenster.2.von)) = true ∧
    ([k3, k4, k5, k6, k7, k8, k9].all fun u => u.fenster.1 == Einheit.lebensmonat) = true ∧
    ([k1, k2].all fun u => u.fenster.1 == Einheit.lebenswoche) = true := by
  decide

/-- **Satz (§ 4 EKPUV):** Die Fenster der vier Ultraschalluntersuchungen folgen aufeinander ohne Überschneidung. -/
theorem ultraschall_fenster_getrennt :
    (([ultraschall1, ultraschall2, ultraschall3].zip [ultraschall2, ultraschall3, ultraschall4]).all
      fun p => decide (p.1.fenster.bis < p.2.fenster.von)) = true := by
  decide

/-- **Satz (§ 2 EKPUV):** Genau fünf Schwangerenuntersuchungen (alle) und genau fünf Kindesuntersuchungen
    (die ersten fünf) sind erforderlich. -/
theorem fuenf_plus_fuenf :
    alleSchwangerenuntersuchungen.length = 5 ∧
    (alleKindesuntersuchungen.filter Kindesuntersuchung.pflicht) = [k1, k2, k3, k4, k5] := by
  decide

/-- **Satz (§ 12 Abs 6 EKPUV, § 2 EKPUV Satz 2):** Die Untersuchungen 6 bis 9 des Kindes sind keine Voraussetzung. -/
theorem freiwillige_nicht_pflicht :
    ([k6, k7, k8, k9].all fun u => !u.pflicht) = true := by
  decide

/-- **Satz (§ 10 Abs 1 EKPUV):** Die fünf Pflichtuntersuchungen des Kindes enden spätestens im 14. Lebensmonat; ihr
    letztes Fenster endet genau dort (Grenze, die Untersuchung 6 beginnt erst im 22. Lebensmonat und ist nicht Pflicht). Für die beiden Fenster in
    Lebenswochen (Untersuchungen 1 und 2) prüft der Satz keine Obergrenze; sie stehen an den Beispielen unten. -/
theorem kind_pflicht_bis_14_lebensmonat :
    ((alleKindesuntersuchungen.filter Kindesuntersuchung.pflicht).all
      fun u => u.fenster.1 == Einheit.lebenswoche || decide (u.fenster.2.bis ≤ 14)) = true ∧
    k5.fenster.2.bis = 14 ∧ k6.fenster.2.von = 22 := by
  decide

/-- **Satz (§ 12 Abs 1 EKPUV, § 2 Abs 2 EKPG):** Alle Kindesuntersuchungen mit Fenster in Lebensmonaten enden spätestens im 62. Lebensmonat (die Lebenswochen-Fenster
    sind ausgenommen). -/
theorem kind_bis_62_lebensmonat :
    (alleKindesuntersuchungen.all
      fun u => u.fenster.1 == Einheit.lebenswoche || decide (u.fenster.2.bis ≤ 62)) = true := by
  decide

/-- Beispiel: Kind, geboren am 15. März 2027. Lebenswoche 1 reicht vom 15. bis 21. März; die 4. Lebenswoche beginnt
    am 5. April; Lebensmonat 3 beginnt am 15. Mai, Lebensmonat 5 endet am 14. August. -/
theorem beispiel_kind_fenster_ordnung :
    fensterBeginn ⟨2027, 3, 15⟩ k1.fenster = ⟨2027, 3, 15⟩ ∧
    fensterEnde ⟨2027, 3, 15⟩ k1.fenster = ⟨2027, 3, 21⟩ ∧
    fensterBeginn ⟨2027, 3, 15⟩ k2.fenster = ⟨2027, 4, 5⟩ ∧
    fensterEnde ⟨2027, 3, 15⟩ k2.fenster = ⟨2027, 5, 2⟩ ∧
    fensterBeginn ⟨2027, 3, 15⟩ k3.fenster = ⟨2027, 5, 15⟩ ∧
    fensterEnde ⟨2027, 3, 15⟩ k3.fenster = ⟨2027, 8, 14⟩ := by
  decide +kernel

/-- Beispiel (Klemmregel): Kind, geboren am 31. Jänner 2027. Der 1. Lebensmonat endet am 27. Februar, der 2.
    beginnt am 28. Februar (`Datum.plusMonate`, § 902 Abs 2 ABGB) und endet am 30. März; die Monate schließen
    lückenlos aneinander an. -/
theorem beispiel_lebensmonate_klemmregel :
    lebensmonatEnde ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 27⟩ ∧ lebensmonatBeginn ⟨2027, 1, 31⟩ 2 = ⟨2027, 2, 28⟩ ∧
    lebensmonatEnde ⟨2027, 1, 31⟩ 2 = ⟨2027, 3, 30⟩ ∧
    Datum.folgetag (lebensmonatEnde ⟨2027, 1, 31⟩ 1) = lebensmonatBeginn ⟨2027, 1, 31⟩ 2 := by
  decide

/-- Grenzen beidseitig (§ 10 Abs 2 EKPUV, Geburt am 15. März 2027): Am 21. März (7. Tag) ist die erste
    Kindesuntersuchung noch in der ersten Lebenswoche, am 22. März nicht mehr (Lesart: Lebenstage ab dem Geburtstag als Tag 0). Zählte
    man die Woche wie eine Frist nach § 903 ABGB (der Geburtstag zählt nicht mit), wäre auch der 22. März noch in der ersten Woche. -/
theorem erste_kindesuntersuchung_grenze :
    imFenster ⟨2027, 3, 15⟩ k1.fenster ⟨2027, 3, 21⟩ = true ∧
    imFenster ⟨2027, 3, 15⟩ k1.fenster ⟨2027, 3, 22⟩ = false ∧
    imFenster ⟨2027, 3, 15⟩ k1.fenster ⟨2027, 3, 14⟩ = false := by
  decide +kernel

/-- Grenzen beidseitig (§ 10 Abs 6 EKPUV, Geburt am 15. März 2027): Die fünfte Untersuchung ist bis zum Ablauf des
    14. Lebensmonats (14. Mai 2028) vorzunehmen, am 15. Mai 2028 ist die Frist abgelaufen; sie beginnt im 10.
    Lebensmonat (15. Dezember 2027), am Vortag noch nicht. -/
theorem fuenfte_kindesuntersuchung_grenze :
    imFenster ⟨2027, 3, 15⟩ k5.fenster ⟨2028, 5, 14⟩ = true ∧
    imFenster ⟨2027, 3, 15⟩ k5.fenster ⟨2028, 5, 15⟩ = false ∧
    imFenster ⟨2027, 3, 15⟩ k5.fenster ⟨2027, 12, 15⟩ = true ∧
    imFenster ⟨2027, 3, 15⟩ k5.fenster ⟨2027, 12, 14⟩ = false := by
  decide

/-- Grenzen beidseitig (§ 3 Abs 3 EKPUV): Die zweite Schwangerenuntersuchung ist ab der 18. bis in der 22.
    Schwangerschaftswoche vorzunehmen; die 17. und die 23. Woche liegen außerhalb. -/
theorem zweite_schwangerenuntersuchung_grenze :
    zweite.fenster.enthaelt 18 = true ∧ zweite.fenster.enthaelt 17 = false ∧
    zweite.fenster.enthaelt 22 = true ∧ zweite.fenster.enthaelt 23 = false := by
  decide

/-- Grenzen beidseitig (§ 3 Abs 6 EKPUV): Die fünfte Untersuchung ab der 35. (die 34. gehört zur vierten) bis zur 38.
    Woche; die 39. Woche ist außerhalb. -/
theorem fuenfte_schwangerenuntersuchung_grenze :
    fuenfte.fenster.enthaelt 35 = true ∧ fuenfte.fenster.enthaelt 34 = false ∧
    fuenfte.fenster.enthaelt 38 = true ∧ fuenfte.fenster.enthaelt 39 = false ∧
    vierte.fenster.enthaelt 34 = true := by
  decide

/-- **Satz (§ 5 und § 6 EKPUV, § 4 EKPUV):** Das Fenster der freiwilligen Schwangerenleistungen liegt in den
    Schwangerschaftswochen 8 bis 38; Allgemeinuntersuchung, Gesundheitsgespräch und erste Hebammenberatung haben
    dasselbe Fenster 14 bis 20. -/
theorem freiwillige_fenster :
    (([ultraschall1, ultraschall2, ultraschall3, ultraschall4, allgemeinmedizinisch, gesundheitsgespraech,
      hebamme1, hebamme2].all fun l => decide (8 ≤ l.fenster.von ∧ l.fenster.bis ≤ 38))) = true ∧
    allgemeinmedizinisch.fenster = gesundheitsgespraech.fenster ∧ gesundheitsgespraech.fenster = hebamme1.fenster := by
  decide

/-! ## Freiwillige Leistungen: Bedingung „erst nach“ (§§ 5, 6, 7) und Elternberatung (§ 8) -/

/-- § 5 Satz 2, § 6 Satz 2 und § 7 Abs 1 Satz 2 EKPUV: Die allgemein- und familienmedizinische Untersuchung, das Gesundheitsgespräch und
    die erste Hebammenberatung „kann erst nach Durchführung“ der ärztlichen Untersuchung nach § 3 Abs 2 oder, „bei verspätet
    festgestellter Schwangerschaft“, nach § 3 Abs 3 erfolgen. `ja` heißt nur, dass diese **notwendige** Bedingung erfüllt ist (ob die
    Leistung dann erfolgt, entscheidet das Modell nicht); `nein`: sie kann noch nicht erfolgen. „Verspätet festgestellt“ ist eine
    Wertung (Eingabe).
    @key 20013273/p5/t1/satz2, 20013273/p6/t1/satz2, 20013273/p7/abs1/satz2 -/
def erstNachUntersuchungMoeglich (nachAbs2 nachAbs3 : Bool) (spaetFestgestellt : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool nachAbs2) (Wertung.und spaetFestgestellt (Wertung.ofBool nachAbs3))

/-- **„Kann erst nach“, beide Seiten (Nicht-Leerheit):** Nach der Untersuchung nach Abs 2 ist die Bedingung erfüllt; nach der nach
    Abs 3 nur bei verspätet festgestellter Schwangerschaft, bei offener Wertung bleibt es offen. -/
theorem erst_nach_untersuchung_grenzen :
    erstNachUntersuchungMoeglich true false .nein = .ja ∧ erstNachUntersuchungMoeglich false false .ja = .nein ∧
    erstNachUntersuchungMoeglich false true .ja = .ja ∧ erstNachUntersuchungMoeglich false true .nein = .nein ∧
    erstNachUntersuchungMoeglich false true .offen = .offen := by
  decide

/-- **Satz („kann erst nach“, notwendige Bedingung):** Ist keine der beiden Untersuchungen durchgeführt, kann die Leistung nicht
    erfolgen, wie auch immer „verspätet“ gewertet wird (feststehend schlägt offen). -/
theorem erst_nach_ohne_untersuchung_nie (w : Wertung) : erstNachUntersuchungMoeglich false false w = .nein := by
  cases w <;> rfl

/-- § 8 EKPUV: Ist am Tag `tag` die Beratung durch eine Familienberatungsstelle vorgesehen? „Ab ärztlich festgestellter Schwangerschaft
    bis zur Vollendung des ersten Lebensjahres des Kindes“: ab dem Tag der Feststellung (`feststellung`); `geburt = none` heißt, das
    Kind ist am Tag noch nicht geboren. **Lesart:** Mit der Geburt gilt die Beratung bis zum Vortag des ersten Geburtstags (`Datum.plusJahre`
    mit Klemmregel); am ersten Geburtstag selbst ist `offen`, ob das erste Lebensjahr schon vollendet ist. Die Beratung ist freiwillig
    (§ 2 Satz 2 EKPUV) und geht in `kbgErfuellt` nicht ein; `nein` heißt nur, dass § 8 sie zu diesem Tag nicht vorsieht.
    @key 20013273/p8/t1 -/
def elternberatungVorgesehen (feststellung : Datum) (geburt : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt tag feststellung then .nein
  else
    match geburt with
    | none => .ja
    | some g =>
        if Datum.lt tag (Datum.plusJahre g 1) then .ja
        else if tag == Datum.plusJahre g 1 then .offen
        else .nein

/-- **§ 8 EKPUV, beide Seiten der Grenzen:** Schwangerschaft am 10. Mai 2027 festgestellt, Geburt am 3. Dezember 2027. Am 9. Mai 2027
    ist die Beratung nicht vorgesehen, am 10. Mai ja; bis einschließlich 2. Dezember 2028 `ja`, am ersten Geburtstag (3. Dezember 2028)
    `offen`, danach `nein`. Vor der Geburt (`none`) gilt dasselbe ab der Feststellung. Geburt am 29. Februar 2028: Der erste Geburtstag
    ist nach der Klemmregel der 28. Februar 2029. -/
theorem elternberatung_grenzen :
    elternberatungVorgesehen ⟨2027, 5, 10⟩ (some ⟨2027, 12, 3⟩) ⟨2027, 5, 9⟩ = .nein ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ (some ⟨2027, 12, 3⟩) ⟨2027, 5, 10⟩ = .ja ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ (some ⟨2027, 12, 3⟩) ⟨2028, 12, 2⟩ = .ja ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ (some ⟨2027, 12, 3⟩) ⟨2028, 12, 3⟩ = .offen ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ (some ⟨2027, 12, 3⟩) ⟨2028, 12, 4⟩ = .nein ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ none ⟨2027, 5, 9⟩ = .nein ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ none ⟨2027, 6, 1⟩ = .ja ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ (some ⟨2028, 2, 29⟩) ⟨2029, 2, 27⟩ = .ja ∧
    elternberatungVorgesehen ⟨2027, 5, 10⟩ (some ⟨2028, 2, 29⟩) ⟨2029, 2, 28⟩ = .offen := by
  decide +kernel

/-! ## Weitergewährung des Kinderbetreuungsgeldes in voller Höhe (§ 2, § 9, § 11 EKPUV) -/

/-- Tatsachen zum Verlauf der Schwangerschaft für die Prüfung nach § 9 EKPUV. Die Wertungen `spaetFeststellbar` und
    `keinAnlassGlaubhaft` sind die Eingaben zu den zwei Alternativen des § 9 Abs 2 EKPUV („erst nach der 20. Schwangerschaftswoche
    feststellbar“ oder „kein Anlass … glaubhaft“), je ein Merkmal je Wertung. -/
structure Verlauf where
  /-- Schwangerschaftswoche, in der die Schwangerschaft ärztlich festgestellt wurde (Tatsache). -/
  festgestelltInWoche : Nat
  /-- Schwangerschaftswoche der Geburt (Tatsache). -/
  geburtInWoche : Nat
  /-- § 9 Abs 2 EKPUV, erste Alternative: Die Schwangerschaft war „trotz ärztlicher Untersuchung erst nach der 20. Schwangerschaftswoche
      feststellbar“ (Wertung; unbestimmt, deshalb Voreinstellung offen). Zählt nur, wenn die Feststellung nach der 20. Woche liegt
      (`Verlauf.abs2Voraussetzung`). -/
  spaetFeststellbar : Wertung := .offen
  /-- § 9 Abs 2 EKPUV, zweite Alternative: Die Schwangere kann glaubhaft machen, dass für sie kein Anlass zu einer Untersuchung
      bestand, aufgrund deren sie von der Schwangerschaft erfahren hätte (Wertung; Voreinstellung offen). -/
  keinAnlassGlaubhaft : Wertung := .offen

/-- § 9 Abs 2 EKPUV: Die Voraussetzung ist erfüllt, wenn die Schwangerschaft erst nach der 20. Woche feststellbar war (die Tatsache, dass
    die Feststellung nach der 20. Woche liegt, und die Wertung `spaetFeststellbar`) **oder** die Schwangere glaubhaft macht, dass kein
    Anlass bestand (`keinAnlassGlaubhaft`). Eine Feststellung in der 20. Woche oder früher erfüllt die erste Alternative feststehend
    nicht (Kleene: `nein` schlägt die Wertung). -/
def Verlauf.abs2Voraussetzung (v : Verlauf) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool (20 < v.festgestelltInWoche)) v.spaetFeststellbar) v.keinAnlassGlaubhaft

/-- § 9 Abs 2 EKPUV (Lesart: „ab dem Zeitpunkt der Feststellung der Schwangerschaft vorgesehen“ = das Fenster hat nicht vor der
    Feststellungswoche geendet): ist die Untersuchung `u` nach dieser Regel erforderlich? Liegt die Feststellung
    nicht nach dem Ende des Fensters (bis einschließlich dessen letzter Woche), ist sie erforderlich (`ja`); danach hängt es von
    `Verlauf.abs2Voraussetzung` ab (die Verneinung der Wertung).
    @key 20013273/p9/abs2 -/
def erforderlichNachAbs2 (v : Verlauf) (u : Schwangerenuntersuchung) : Wertung :=
  if v.festgestelltInWoche ≤ u.fenster.bis then .ja else Wertung.nicht v.abs2Voraussetzung

/-- § 9 Abs 3 EKPUV (Lesart, siehe Kopf): gilt die Untersuchung `u` trotz der Geburt als erforderlich? Nur für die
    dritte bis fünfte Untersuchung geregelt; Geburt vor dem Fenster: `nein`, nach dem Fenster: `ja`, im Fenster
    **offen**. Die erste und zweite Untersuchung nennt Abs 3 nicht: dort immer `ja`.
    @key 20013273/p9/abs3 -/
def erforderlichNachAbs3 (v : Verlauf) (u : Schwangerenuntersuchung) : Wertung :=
  match u with
  | dritte | vierte | fuenfte =>
      if v.geburtInWoche < u.fenster.von then .nein
      else if u.fenster.bis < v.geburtInWoche then .ja else .offen
  | _ => .ja

/-- § 9 Abs 2 und 3 EKPUV zusammen: Die Untersuchung `u` ist erforderlich, wenn beide Regeln sie nicht ausschließen
    (Kleene-„und“: ein feststehendes `nein` schlägt ein offenes). -/
def erforderlich (v : Verlauf) (u : Schwangerenuntersuchung) : Wertung :=
  Wertung.und (erforderlichNachAbs2 v u) (erforderlichNachAbs3 v u)

/-- Nachweis der Untersuchungen und die Wertungen zu § 9 Abs 1 und § 11 EKPUV („nicht zu vertreten“).
    Die Tatsachen sind Pflichtfelder, die Wertungen haben die Voreinstellung offen. -/
structure Nachweis where
  /-- Wurde die Schwangerenuntersuchung im Fenster vorgenommen (Tatsache)? -/
  schwangereRechtzeitig : Schwangerenuntersuchung → Bool
  /-- Wurde die Kindesuntersuchung im Fenster vorgenommen (Tatsache; nur 1 bis 5 gehen ein)? -/
  kindRechtzeitig : Kindesuntersuchung → Bool
  /-- § 3 Abs 2 EKPUV: Wurde die erste labormedizinische Untersuchung nach Anlage A rechtzeitig vorgenommen, also im Fenster der
      ersten Schwangerenuntersuchung (Tatsache)? War das Fenster bei der Feststellung schon vorbei (§ 9 Abs 2), zählt, ob sie
      überhaupt vorgenommen wurde. -/
  laborErsteRechtzeitig : Bool
  /-- § 3 Abs 4 EKPUV: dasselbe für die zweite labormedizinische Untersuchung (Fenster der dritten Schwangerenuntersuchung). -/
  laborZweiteRechtzeitig : Bool
  /-- § 9 Abs 1 EKPUV, § 7 Abs 3 Z 1, § 24c Abs 2 Z 1 KBGG: Ist es nicht zu vertreten, dass die erste Laboruntersuchung nicht
      rechtzeitig erfolgte oder unterblieb (Wertung)? -/
  laborErsteNichtZuVertreten : Wertung := .offen
  /-- Dasselbe für die zweite Laboruntersuchung. -/
  laborZweiteNichtZuVertreten : Wertung := .offen
  /-- § 9 Abs 1 EKPUV: Überschreitung der Schwangerenuntersuchung von der Schwangeren nicht zu vertreten (Wertung). -/
  schwangereNichtZuVertreten : Schwangerenuntersuchung → Wertung := fun _ => .offen
  /-- § 11 EKPUV: Überschreitung der Kindesuntersuchung von den Eltern nicht zu vertreten (Wertung). -/
  kindNichtZuVertreten : Kindesuntersuchung → Wertung := fun _ => .offen

/-- Genügt die Schwangerenuntersuchung `u` (§ 2, § 9 EKPUV)? `ja`, wenn sie nicht erforderlich ist, rechtzeitig
    erfolgte oder die Überschreitung nicht zu vertreten ist; `nein`, wenn sie feststeht erforderlich und weder
    rechtzeitig noch entschuldigt ist; sonst `offen`.
    @key 20013273/p9/abs1 -/
def schwangereGenuegt (v : Verlauf) (n : Nachweis) (u : Schwangerenuntersuchung) : Wertung :=
  Wertung.oder (Wertung.nicht (erforderlich v u))
    (Wertung.oder (Wertung.ofBool (n.schwangereRechtzeitig u)) (n.schwangereNichtZuVertreten u))

/-- Genügt die Kindesuntersuchung `u` (§ 2, § 10, § 11 EKPUV)? Nur die Untersuchungen 1 bis 5 sind erforderlich.
    @key 20013273/p10/abs1, 20013273/p11/t1 -/
def kindGenuegt (n : Nachweis) (u : Kindesuntersuchung) : Wertung :=
  if u.pflicht then Wertung.oder (Wertung.ofBool (n.kindRechtzeitig u)) (n.kindNichtZuVertreten u) else .ja

/-- **Satz (§ 2 EKPUV Satz 2, § 12 Abs 6 EKPUV):** Die 6. bis 9. Kindesuntersuchung gehen in die Prüfung nicht ein: für jeden
    Nachweis ist `kindGenuegt` dort `ja`, ob die Untersuchung gemacht wurde oder nicht und wie die Wertung ausfällt. -/
theorem kindGenuegt_freiwillig (n : Nachweis) (u : Kindesuntersuchung) (h : u = k6 ∨ u = k7 ∨ u = k8 ∨ u = k9) :
    kindGenuegt n u = .ja := by
  rcases h with rfl | rfl | rfl | rfl <;> rfl

/-- § 3 Abs 2 und § 9 Abs 2 EKPUV: Genügt der Stand zur ersten labormedizinischen Untersuchung? Verlangt wird sie bei jedem
    Verlauf (Lesart, siehe Kopf).
    @key 20013273/p3/abs2 -/
def laborErsteGenuegt (n : Nachweis) : Wertung :=
  Wertung.oder (Wertung.ofBool n.laborErsteRechtzeitig) n.laborErsteNichtZuVertreten

/-- § 3 Abs 4 und § 9 Abs 2 EKPUV: Genügt der Stand zur zweiten labormedizinischen Untersuchung? Sie gehört zur dritten
    Schwangerenuntersuchung und entfällt nur mit ihr durch die Geburt nach § 9 Abs 3 (Lesart, siehe Kopf), nicht durch eine späte
    Feststellung.
    @key 20013273/p3/abs4 -/
def laborZweiteGenuegt (v : Verlauf) (n : Nachweis) : Wertung :=
  Wertung.oder (Wertung.nicht (erforderlichNachAbs3 v dritte))
    (Wertung.oder (Wertung.ofBool n.laborZweiteRechtzeitig) n.laborZweiteNichtZuVertreten)

/-- § 2 EKPUV: Sind alle für die Weitergewährung des Kinderbetreuungsgeldes in voller Höhe erforderlichen
    Untersuchungen nachgewiesen (Kleene-Verknüpfung über die zehn Untersuchungen; `offen`, wenn nur eine Wertung
    fehlt)? Dazu gehören die beiden labormedizinischen Untersuchungen (§ 3 Abs 2 und 4, § 9 Abs 2). Die Nachweisfristen des § 7 Abs 2 KBGG sind nicht Teil dieser Prüfung.
    @key 20013273/p2/t1/satz1, 20012320/p2/abs2/satz1 -/
def kbgErfuellt (v : Verlauf) (n : Nachweis) : Wertung :=
  Wertung.und
    ((alleSchwangerenuntersuchungen.map (schwangereGenuegt v n) ++
      alleKindesuntersuchungen.map (kindGenuegt n)).foldl Wertung.und .ja)
    (Wertung.und (laborErsteGenuegt n) (laborZweiteGenuegt v n))

/-- Beispieltatsachen (Muster, keine Rechtsregel): rechtzeitige Feststellung in der 8. Woche, Geburt in der 40. Woche. -/
def musterRegelverlauf : Verlauf := { festgestelltInWoche := 8, geburtInWoche := 40 }

/-- Alle zehn Untersuchungen rechtzeitig (Tatsachen), alle Wertungen offen (Voreinstellung). -/
def allesRechtzeitig : Nachweis :=
  { schwangereRechtzeitig := fun _ => true, kindRechtzeitig := fun _ => true, laborErsteRechtzeitig := true, laborZweiteRechtzeitig := true }

/-- Wie `allesRechtzeitig`, aber die dritte Schwangerenuntersuchung fehlt. -/
def dritteFehlt : Nachweis :=
  { schwangereRechtzeitig := fun u => u != dritte, kindRechtzeitig := fun _ => true,
    laborErsteRechtzeitig := true, laborZweiteRechtzeitig := true }

/-- *Ausgewiesen* (entfaltet die Definition `dritteFehlt`): Im Beispiel `dritteFehlt` fehlt genau die dritte Schwangerenuntersuchung, alle
    anderen (und alle Kindesuntersuchungen) sind rechtzeitig. -/
theorem dritte_fehlt_genau_die_dritte :
    alleSchwangerenuntersuchungen.filter (fun u => !dritteFehlt.schwangereRechtzeitig u) = [dritte] ∧
    (alleKindesuntersuchungen.all dritteFehlt.kindRechtzeitig) = true := by
  decide

/-- **Beispiel (Nicht-Leerheit, Ausgang `ja`):** Wer alle Untersuchungen rechtzeitig hat, erfüllt die Voraussetzung. -/
theorem beispiel_ja : kbgErfuellt musterRegelverlauf allesRechtzeitig = .ja := by decide

/-- **Beispiel (§ 2 EKPUV, Gegenprobe zu `beispiel_ja`):** Auch ohne die 6. bis 9. Kindesuntersuchung (nur die Pflichtuntersuchungen
    sind rechtzeitig gemacht) ist die Voraussetzung erfüllt. -/
theorem beispiel_ja_ohne_k6_bis_k9 :
    kbgErfuellt musterRegelverlauf { allesRechtzeitig with kindRechtzeitig := Kindesuntersuchung.pflicht } = .ja := by decide

/-- **Beispiel (Ausgang `nein`):** Fehlt die dritte Schwangerenuntersuchung und ist die Überschreitung ausdrücklich zu
    vertreten, ist die Voraussetzung nicht erfüllt. -/
theorem beispiel_nein :
    kbgErfuellt musterRegelverlauf { dritteFehlt with schwangereNichtZuVertreten := fun _ => .nein } = .nein := by decide

/-- **Beispiel (Ausgang `offen`):** Fehlt die dritte Schwangerenuntersuchung und ist offen, ob die Überschreitung zu
    vertreten ist (Voreinstellung), bleibt das Ergebnis offen: das Modell entscheidet es nicht (RS0130213). -/
theorem beispiel_offen : kbgErfuellt musterRegelverlauf dritteFehlt = .offen := by decide

/-- **Beispiel (Entschuldigung):** Ist die Überschreitung nicht zu vertreten, ist die Voraussetzung auch ohne die dritte
    Untersuchung erfüllt (§ 9 Abs 1 EKPUV). -/
theorem beispiel_entschuldigt :
    kbgErfuellt musterRegelverlauf { dritteFehlt with schwangereNichtZuVertreten := fun _ => .ja } = .ja := by decide

/-- **Satz (§ 3 Abs 2, § 9 Abs 2 EKPUV):** Fehlt die erste labormedizinische Untersuchung und ist das zu vertreten, ist die
    Voraussetzung bei jedem Verlauf und jedem sonstigen Nachweis nicht erfüllt, auch bei später Feststellung. -/
theorem labor_erste_unentbehrlich (v : Verlauf) (n : Nachweis) (h : n.laborErsteRechtzeitig = false)
    (hw : n.laborErsteNichtZuVertreten = .nein) : kbgErfuellt v n = .nein := by
  have h1 : laborErsteGenuegt n = .nein := by simp [laborErsteGenuegt, h, hw, Wertung.ofBool, Wertung.oder]
  have h2 : ∀ a b : Wertung, Wertung.und a (Wertung.und .nein b) = .nein := by
    intro a b; cases a <;> cases b <;> rfl
  unfold kbgErfuellt
  rw [h1]
  exact h2 _ _

example : kbgErfuellt musterRegelverlauf
    { allesRechtzeitig with laborErsteRechtzeitig := false, laborErsteNichtZuVertreten := .nein } = .nein :=
  labor_erste_unentbehrlich _ _ rfl rfl

/-- **Satz (offen ist nicht ja):** Fehlt die erste labormedizinische Untersuchung und ist offen, ob das zu vertreten ist, ist
    das Ergebnis bei keinem Verlauf „ja“. -/
theorem labor_erste_offen (v : Verlauf) (n : Nachweis) (h : n.laborErsteRechtzeitig = false)
    (hw : n.laborErsteNichtZuVertreten = .offen) : kbgErfuellt v n ≠ .ja := by
  have h1 : laborErsteGenuegt n = .offen := by simp [laborErsteGenuegt, h, hw, Wertung.ofBool, Wertung.oder]
  have h2 : ∀ a b : Wertung, Wertung.und a (Wertung.und .offen b) ≠ .ja := by
    intro a b; cases a <;> cases b <;> decide
  unfold kbgErfuellt
  rw [h1]
  exact h2 _ _

example : kbgErfuellt musterRegelverlauf { allesRechtzeitig with laborErsteRechtzeitig := false } ≠ .ja :=
  labor_erste_offen _ _ rfl rfl

/-- **Beispiel (§ 9 Abs 2 EKPUV, Feststellung in der 24. Woche, Anlassfrage bejaht):** Die erste und zweite Schwangerenuntersuchung
    müssen nicht nachgeholt werden, die erste Laboruntersuchung schon: ohne sie und mit offener Wertung ist das Ergebnis offen,
    mit ihr „ja“. -/
theorem labor_bei_spaeter_feststellung :
    let v : Verlauf := { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja }
    let n : Nachweis := { allesRechtzeitig with schwangereRechtzeitig := fun u => u != erste && u != zweite }
    erforderlich v erste = .nein ∧ kbgErfuellt v n = .ja ∧ kbgErfuellt v { n with laborErsteRechtzeitig := false } = .offen := by
  decide

/-- **Beispiel (Entschuldigung):** Ist es nicht zu vertreten, dass eine Laboruntersuchung nicht rechtzeitig erfolgte, schadet
    das nicht. -/
theorem labor_entschuldigt :
    kbgErfuellt musterRegelverlauf
        { allesRechtzeitig with laborErsteRechtzeitig := false, laborErsteNichtZuVertreten := .ja } = .ja ∧
    kbgErfuellt musterRegelverlauf
        { allesRechtzeitig with laborZweiteRechtzeitig := false, laborZweiteNichtZuVertreten := .ja } = .ja := by
  decide

/-- **Beispiel (zweite Laboruntersuchung, Grenzen der Geburt):** Fehlt sie und ist das zu vertreten, schadet das bei Geburt in
    der 23. Woche (vor dem Fenster der dritten Untersuchung) nicht, in der 24. und 28. Woche bleibt es offen (wie die dritte
    Untersuchung selbst, § 9 Abs 3), in der 29. Woche ist es ein „nein“. -/
theorem labor_zweite_grenzen :
    let n : Nachweis := { allesRechtzeitig with laborZweiteRechtzeitig := false, laborZweiteNichtZuVertreten := .nein }
    laborZweiteGenuegt { festgestelltInWoche := 8, geburtInWoche := 23 } n = .ja ∧
    laborZweiteGenuegt { festgestelltInWoche := 8, geburtInWoche := 24 } n = .offen ∧
    laborZweiteGenuegt { festgestelltInWoche := 8, geburtInWoche := 28 } n = .offen ∧
    laborZweiteGenuegt { festgestelltInWoche := 8, geburtInWoche := 29 } n = .nein ∧
    kbgErfuellt { festgestelltInWoche := 8, geburtInWoche := 29 } n = .nein := by
  decide

/-- **Satz (§ 9 Abs 3 EKPUV, feststehend schlägt offen):** Liegt die Geburt vor dem Fenster der dritten Untersuchung
    (Woche `g < 24`), ist die dritte, vierte und fünfte Untersuchung nicht erforderlich, ganz gleich, wie § 9 Abs 2
    ausfällt (auch bei offener Wertung) und in welcher Woche die Schwangerschaft festgestellt wurde. -/
theorem geburt_vor_fenster_entscheidet (w : Wertung) (f g : Nat) (hg : g < 24) (u : Schwangerenuntersuchung)
    (hu : u = dritte ∨ u = vierte ∨ u = fuenfte) :
    erforderlich { festgestelltInWoche := f, geburtInWoche := g, spaetFeststellbar := w } u = .nein := by
  have hu' : ∀ a : Wertung, Wertung.und a .nein = .nein := by intro a; cases a <;> rfl
  have h3 : erforderlichNachAbs3 { festgestelltInWoche := f, geburtInWoche := g, spaetFeststellbar := w } u = .nein := by
    have h30 : g < 30 := by omega
    have h35 : g < 35 := by omega
    rcases hu with rfl | rfl | rfl <;> simp [erforderlichNachAbs3, Schwangerenuntersuchung.fenster, hg, h30, h35]
  unfold erforderlich
  rw [h3]
  exact hu' _

/-- Grenzen der Geburt beidseitig (§ 9 Abs 3 EKPUV, dritte Untersuchung, Fenster 24 bis 28): Geburt in der 23. Woche
    (vor dem Fenster): `nein`; in der 24. und 28. Woche (im Fenster): offen; in der 29. Woche (nach dem Fenster): `ja`. -/
theorem geburt_grenzen_dritte :
    erforderlich { festgestelltInWoche := 1, geburtInWoche := 23 } dritte = .nein ∧
    erforderlich { festgestelltInWoche := 1, geburtInWoche := 24 } dritte = .offen ∧
    erforderlich { festgestelltInWoche := 1, geburtInWoche := 28 } dritte = .offen ∧
    erforderlich { festgestelltInWoche := 1, geburtInWoche := 29 } dritte = .ja := by decide

/-- Grenzen der Feststellung beidseitig (§ 9 Abs 2 EKPUV, zweite Untersuchung, Fenster 18 bis 22): Feststellung in der 22. Woche: noch
    erforderlich; in der 23. Woche mit später Feststellbarkeit (`spaetFeststellbar = ja`): nicht mehr erforderlich; sind beide
    Alternativen `nein`: erforderlich; sind sie offen: offen. -/
theorem feststellung_grenzen_zweite :
    erforderlich { festgestelltInWoche := 22, geburtInWoche := 40, spaetFeststellbar := .ja } zweite = .ja ∧
    erforderlich { festgestelltInWoche := 23, geburtInWoche := 40, spaetFeststellbar := .ja } zweite = .nein ∧
    erforderlich { festgestelltInWoche := 23, geburtInWoche := 40, spaetFeststellbar := .nein, keinAnlassGlaubhaft := .nein } zweite = .ja ∧
    erforderlich { festgestelltInWoche := 23, geburtInWoche := 40 } zweite = .offen := by decide

/-- **Die zwei Alternativen des § 9 Abs 2 EKPUV** (`Verlauf.abs2Voraussetzung`): (1) Wer in der 20. Woche oder früher festgestellt wurde,
    erfüllt die erste Alternative feststehend nicht, auch wenn „spät feststellbar“ als `ja` eingegeben wird; ab der 21. Woche zählt die
    Wertung. (2) „Kein Anlass glaubhaft“ genügt für sich allein, auch bei früher Feststellung. (3) Sind beide verneint, ist die
    Voraussetzung nicht erfüllt. -/
theorem abs2_alternativen :
    ({ festgestelltInWoche := 20, geburtInWoche := 40, spaetFeststellbar := .ja, keinAnlassGlaubhaft := .nein } : Verlauf).abs2Voraussetzung = .nein ∧
    ({ festgestelltInWoche := 21, geburtInWoche := 40, spaetFeststellbar := .ja, keinAnlassGlaubhaft := .nein } : Verlauf).abs2Voraussetzung = .ja ∧
    ({ festgestelltInWoche := 21, geburtInWoche := 40, spaetFeststellbar := .nein, keinAnlassGlaubhaft := .nein } : Verlauf).abs2Voraussetzung = .nein ∧
    ({ festgestelltInWoche := 8, geburtInWoche := 40, spaetFeststellbar := .nein, keinAnlassGlaubhaft := .ja } : Verlauf).abs2Voraussetzung = .ja ∧
    ({ festgestelltInWoche := 20, geburtInWoche := 40, spaetFeststellbar := .ja } : Verlauf).abs2Voraussetzung = .offen ∧
    ({ festgestelltInWoche := 21, geburtInWoche := 40 } : Verlauf).abs2Voraussetzung = .offen := by
  decide

/-- **Satz (Monotonie in der Wertung „nicht zu vertreten“):** Entscheidet man diese Wertung (für die Untersuchung `u`
    der Schwangeren), verfeinert sich das Ergebnis `schwangereGenuegt` für jede Untersuchung, jeden Verlauf und jeden
    Nachweis; ein bereits entschiedenes Ergebnis ändert sich dabei nicht. -/
theorem schwangereGenuegt_monoton (v : Verlauf) (n : Nachweis) (u : Schwangerenuntersuchung) (w w' : Wertung)
    (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (schwangereGenuegt v { n with schwangereNichtZuVertreten := fun _ => w } u)
      (schwangereGenuegt v { n with schwangereNichtZuVertreten := fun _ => w' } u) :=
  Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono (Wertung.verfeinert_refl _) h)

/-- Das Gegenstück für die Kindesuntersuchung (§ 11 EKPUV). -/
theorem kindGenuegt_monoton (n : Nachweis) (u : Kindesuntersuchung) (w w' : Wertung) (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (kindGenuegt { n with kindNichtZuVertreten := fun _ => w } u)
      (kindGenuegt { n with kindNichtZuVertreten := fun _ => w' } u) := by
  unfold kindGenuegt
  split
  · exact Wertung.oder_mono (Wertung.verfeinert_refl _) h
  · exact Wertung.verfeinert_refl _

end AustrianLawLean.EKPG.Untersuchungsprogramm

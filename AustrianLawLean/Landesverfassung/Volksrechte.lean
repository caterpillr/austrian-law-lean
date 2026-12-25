import AustrianLawLean.Landesverfassung.Tabelle

/-!
# Volksrechte der Länder: Volksbegehren, Volksabstimmung, Volksbefragung und ihre Quoren (Landesverfassungen)

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Eine künftige Fassung (ab 1. 1. 2027 oder später)
dieser Bestimmungen gibt es am Stichtag nicht. Dokumentnummern (jeweils die Bestimmung, geltend seit dem in der Tabelle genannten Tag):

| Land | Volksbegehren | Volksabstimmung | Volksbefragung |
|---|---|---|---|
| Burgenland | Art 30 `LBG40016829` | Art 33 `LBG40005499` | Art 67 `LBG40005506` |
| Kärnten | Art 31 `LKT40011475` | Art 34 `LKT40007630` | Art 43 `LKT40011479` |
| Niederösterreich | Art 26 `LNO40029398` | Art 27 `LNO40029399`, Art 28 `LNO40029400` | Art 47a `LNO40029424` |
| Oberösterreich | Art 59 `LOO40016970` (Bürgerinnen- und Bürger-Initiative) | Art 60 `LOO40013489` | Art 59 Abs 5, 6 `LOO40016970` |
| Salzburg | Art 21 Abs 2 `LSB12014072` | Art 22 Abs 4 `LSB40014699`, Art 5 Abs 4 `LSB40018519` | Art 29 Abs 3 `LSB12014080` |
| Steiermark | Art 69 `LST40003821`, Art 70 `LST40003822` | Art 72 `LST40017342` | Art 74 `LST40017343` |
| Tirol | Art 37 `LTI40025296` | Art 39 `LTI40047248` | Art 60 `LTI40052229` |
| Vorarlberg | Art 33 `LVB40000059` | Art 35 `LVB40000019` | Art 58 `LVB40000066` |
| Wien | § 131b `LWI40005779` | § 131c `LWI40005780` | Land: nicht in der Stadtverfassung; § 112a Abs 3 `LWI40005741` gilt für die Gemeinde |

Wortlaut der Quoren (ausgewählt; die Zahl in Klammern ist die Zahl, die das Modell verwendet):
* **Wien § 131b Abs 1:** „[…] von der erforderlichen Mindestanzahl der zum Landtag wahlberechtigten Personen gestellt wird
  (Volksbegehren) […]. Die Mindestanzahl beträgt 5 v. H. der bei der letzten Wahl zum Landtag wahlberechtigt gewesenen Personen.“ (5 %)
* **Oberösterreich Art 59 Abs 3:** „Eine Bürgerinnen- und Bürger-Initiative muss von mindestens 2 % der Anzahl der für die vorangegangene
  Wahl zum Landtag Wahlberechtigten unterstützt sein.“ (2 %) **Abs 5:** „Fasst der Landtag oder die Landesregierung über eine
  Bürgerinnen- und Bürger-Initiative, die von mindestens 4 % der Anzahl der für die vorangegangene Wahl zum Landtag Wahlberechtigten
  unterstützt wurde, innerhalb von sechs Monaten keinen der Bürgerinnen- und Bürger-Initiative wenigstens den Grundsätzen nach
  entsprechenden Beschluss, ist die Bürgerinnen- und Bürger-Initiative einer Befragung der Bürgerinnen und Bürger zu unterziehen […].“
* **Niederösterreich Art 26 Abs 2:** „[…] wenn es von 1. mindestens 25.000 zum Landtag wahlberechtigten Landesbürgern oder 2. mindestens
  50 Gemeinden des Landes Niederösterreich ausgeht.“ **Art 47a Abs 3:** „Wird einem Volksbegehren nach Artikel 26 Abs. 2 Z 1, das von mehr
  als 10 % der zum Landtag wahlberechtigten Landesbürger unterstützt wird, vom Landtag nicht innerhalb eines Jahres nach seiner
  Unanfechtbarkeit wenigstens den Grundsätzen nach Rechnung getragen, dann ist das Volksbegehren einer Volksbefragung zu unterziehen
  […].“
* **Steiermark Art 69 Abs 3:** „Jedes von mindestens 17.000 der für die Wahl zum Landtag Stimmberechtigten gestellte Volksbegehren ist
  von der Landesregierung unverzüglich dem Landtag zur geschäftsordnungsmäßigen Behandlung vorzulegen.“ **Art 70 Abs 1:** „Ist ein
  Volksbegehren von mindestens 50.000 der für die Wahl zum Landtag Stimmberechtigten gestellt worden und fasst der Landtag innerhalb
  eines Jahres […] keinen dem Volksbegehren entsprechenden Gesetzesbeschluss, ist das Volksbegehren einer Volksabstimmung […] zu
  unterziehen, wenn es die/der Zustellungsbevollmächtigte des Volksbegehrens innerhalb von drei Wochen verlangt.“
* **Salzburg Art 21 Abs 2:** „Jeder von wenigstens 10.000 Stimmberechtigten gestellte und in einer Volksabstimmung angenommene
  Gesetzesantrag (Volksbegehren) ist von der Landesregierung dem Landtag in Form eines Gesetzesvorschlages zur Behandlung vorzulegen.“
* **Tirol Art 37 Abs 1:** „Die Landesregierung hat jeden von wenigstens 7.500 zum Landtag Wahlberechtigten oder von wenigstens 40
  Gemeinden oder von der Stadt Innsbruck auf Grund von Gemeinderatsbeschlüssen gestellten Antrag auf Erlassung, Änderung oder
  Aufhebung von Landesgesetzen (Volksbegehren) unverzüglich dem Landtag vorzulegen.“
* **Kärnten Art 31 Abs 2:** „Ein von mindestens 7.500 zum Landtag wahlberechtigten Personen gestellter Antrag (Volksbegehren) ist […]
  dem Landtag zur Behandlung vorzulegen.“
* **Vorarlberg Art 33 Abs 4:** „Volksbegehren in Angelegenheiten der Gesetzgebung, die von wenigstens 5.000 Stimmberechtigten oder von
  wenigstens zehn Gemeinden auf Grund von Gemeindevertretungsbeschlüssen gestellt werden, sind dem Landtag zur Entscheidung darüber
  vorzulegen […]“. **Abs 5:** „Lehnt es der Landtag ab, einem Volksbegehren, das von wenigstens 10 % der Stimmberechtigten gestellt
  wurde, Rechnung zu tragen, so ist es der Volksabstimmung zu unterziehen.“
* **Burgenland Art 30 Abs 1:** „Die Landesregierung hat ein 1. von mindestens 6 000 zum Landtag wahlberechtigten Bürgerinnen und
  Bürgern, 2. von mindestens zehn Gemeinden auf Grund einstimmig gefasster und übereinstimmender Gemeinderatsbeschlüsse oder 3. von
  mindestens 18 Gemeinden auf Grund übereinstimmender Gemeinderatsbeschlüsse gestelltes Verlangen auf Erlassung, Änderung oder
  Aufhebung von Gesetzen (Volksbegehren) unverzüglich dem Landtag […] zu übermitteln.“ (Der Einleitungsantrag braucht 2 000 Unterschriften,
  Abs 2.)
* **Volksabstimmung über einen Gesetzesbeschluss:** Wien § 131c Abs 1 „[…] wenn der Landtag es beschließt“, Abs 3: „Wenn bei einer
  Beteiligung von wenigstens der Hälfte der zum Landtag Wahlberechtigten die Mehrheit der Abstimmenden den Gesetzesbeschluß ablehnt, hat
  dessen Kundmachung zu unterbleiben.“ Tirol Art 39 Abs 4: „Ein Gesetzesbeschluß gilt als abgelehnt, wenn mehr als 50 v.H. der
  Stimmberechtigten an der Volksabstimmung teilgenommen haben und die Mehrheit der gültigen Stimmen dagegen abgegeben wurde.“
  Burgenland Art 33 Abs 1: „[…] wenn es der Landtag beschließt oder von mindestens 12 000 zum Landtag wahlberechtigten Bürgerinnen und
  Bürgern schriftlich verlangt wird. In diesen Fällen darf der Gesetzesbeschluß erst dann beurkundet, gegengezeichnet und verlautbart
  werden, wenn die Mehrheit der abgegebenen Stimmen ergeben hat, daß der Gesetzesbeschluß des Landtages Gesetzeskraft erhalten soll.“
  Niederösterreich Art 28 Abs 1: „Sie entscheiden mit Mehrheit der abgegebenen gültigen Stimmen darüber, ob der Gesetzesbeschluß
  kundgemacht werden darf.“ Kärnten Art 34 Abs 2: „Über die Annahme oder die Ablehnung entscheidet die Mehrheit der abgegebenen
  gültigen Stimmen.“ Oberösterreich Art 60 Abs 4: „In der Abstimmung entscheidet die Mehrheit der gültig abgegebenen Stimmen.“
  Salzburg Art 5 Abs 4: „In der Volksabstimmung entscheidet die unbedingte Mehrheit der gültig abgegebenen Stimmen.“ Vorarlberg
  Art 35 Abs 3: „In der Volksabstimmung entscheidet die Mehrheit der abgegebenen Stimmen.“ Die Steiermark sagt in Art 72 Abs 7 nur:
  „Gesetzesbeschlüsse, die durch die Volksabstimmung abgelehnt wurden, dürfen nicht kundgemacht werden.“ ohne zu sagen, wann ein
  Gesetzesbeschluss abgelehnt ist.
* **Volksbefragung:** Niederösterreich Art 47a Abs 1: „[…] kann die Landesregierung über Gegenstände ihres Wirkungsbereiches eine Volksbefragung
  abhalten.“ Abs 2: „[…] wenn sie 1. von mindestens 25.000 der zum Landtag wahlberechtigten
  Landesbürger oder 2. von mindestens 50 Gemeinden des Landes Niederösterreich oder 3. vom Landtag […] verlangt wird.“ Steiermark Art 74
  Abs 2: „[…] 1. von mindestens 17.000 der für die Wahl zum Landtag Stimmberechtigten, 2. vom Landtag, 3. von mindestens einem Drittel
  der Mitglieder des Landtages, 4. von der Landesregierung, 5. von mindestens 50 der Gemeinden […].“ Kärnten Art 43 Abs 2: „[…] 1. der
  Landtag beschließt oder 2. mindestens ein Drittel der Mitglieder des Landtages verlangt oder 3. mindestens 7.500 zum Landtag
  wahlberechtigte Personen verlangen.“ Tirol Art 60 Abs 2: „[…] wenn der Landtag dies beschließt oder wenigstens 7.500 zum Landtag
  Wahlberechtigte oder wenigstens 40 Gemeinden […] dies verlangen.“ Vorarlberg Art 58 Abs 2: „[…] a) von wenigstens 5.000
  Stimmberechtigten oder b) von wenigstens zehn Gemeinden […] verlangt oder c) vom Landtag oder d) von der Landesregierung
  beschlossen wird.“ Burgenland Art 67 Abs 2: „[…] wenn dies mindestens 6 000 zum Landtag wahlberechtigte Bürgerinnen und Bürger
  verlangen.“ (Abs 1: „Die Landesregierung kann […] eine Volksbefragung anordnen.“ Ebenso Kärnten Art 43 Abs 1: „kann die Landesregierung eine Volksbefragung anordnen“; Tirol Art 60
  Abs 1: „Die Landesregierung kann […] eine Volksbefragung im gesamten Landesgebiet durchführen.“) Salzburg Art 29 Abs 3: „Eine Volksbefragung nach Art. 5 ist auch durchzuführen, wenn es wenigstens ein Drittel der
  Mitglieder des Landtages verlangt.“
* **Weitere Wege zur Volksabstimmung:** Niederösterreich Art 27 Abs 1: „[…] wenn dies von 1. der Mehrheit der Mitglieder des Landtages
  oder 2. mindestens 25.000 der zum Landtag wahlberechtigten Landesbürger oder 3. mindestens 50 Gemeinden […] innerhalb von sechs Wochen
  nach Fassung des Gesetzesbeschlusses schriftlich verlangt wird.“ Steiermark Art 72 Abs 1: „[…] wenn es 1. der Landtag beschließt oder
  2. binnen sechs Wochen […] verlangt wird: a) von mindestens 50.000 der für die Wahl zum Landtag Stimmberechtigten oder b) von
  mindestens 50 Gemeinden […].“ Tirol Art 39 Abs 1: „[…] wenn der Landtag dies beschließt oder wenn binnen sechs Wochen nach der
  Beschlußfassung wenigstens 7.500 zum Landtag Wahlberechtigte oder wenigstens 40 Gemeinden […] dies verlangen.“ Salzburg Art 22 Abs 4:
  „[…] wenn dies der Landtag beschließt oder die Mehrheit der Mitglieder des Landtages verlangt.“ Vorarlberg Art 35 Abs 1: „[…] wenn eine
  solche binnen acht Wochen nach Fassung des Gesetzesbeschlusses a) unterschriftlich von wenigstens 10.000 Stimmberechtigten oder b) von
  wenigstens zehn Gemeinden […] oder c) von der Mehrheit der Landtagsmitglieder unterschriftlich verlangt oder d) vom Landtag beschlossen
  wird.“ Kärnten Art 34 Abs 1, Oberösterreich Art 60 Abs 1: nur der Landtag.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-VG Art99" --gericht Vfgh` (11 Treffer, nur die Normenlisten gelesen: Rechtssätze zur Anfechtung von
Volksbefragungen und Volksabstimmungen nach Art 141 Abs 3 B-VG und zu Verordnungen; keine zu den Quoren). Keine Entscheidung zu den
Quoren der Landesverfassungen gelesen, daher keine zitiert.

## Befunde

* **Die Länder regeln das Volksbegehren überall im Verfassungstext (`volksbegehren_in_jedem_land_geregelt`), die Zahl schwankt von 5 000 bis
  25 000 (`volksbegehren_absolutzahlen`):** Wien (5 %) und Oberösterreich (2 %) bestimmen das Quorum als Hundertsatz der bei der letzten
  Landtagswahl Wahlberechtigten, die anderen sieben Länder als feste Zahl. Das Modell rechnet den Hundertsatz ohne Rundung
  (`prozent_iff_mindestzahl`: Das Quorum ist erreicht, wenn `p * Wahlberechtigte ≤ 100 * Unterstützer`, gleichbedeutend mit der
  aufgerundeten Mindestzahl).
* **Wien hat auf Landesebene keine Volksbefragung im Verfassungstext (`wien_keine_landesvolksbefragung`):** § 112a Abs 3 WStV betrifft die
  Gemeinde. In Oberösterreich gibt es die Befragung nur als zweite Stufe nach einer Bürgerinnen- und Bürger-Initiative mit 4 % (Art 59 Abs 5).
* **Nur vier Länder haben eine zweite Stufe (`stufe2_nur_vier_laender`):** Niederösterreich (mehr als 10 %, Volksbefragung), Oberösterreich
  (4 %, Befragung), Steiermark (50 000, Volksabstimmung), Vorarlberg (10 %, Volksabstimmung). In allen vier geht es um den Fall, dass der
  Landtag dem Volksbegehren nicht entspricht; die Fristen (ein Jahr, sechs Monate, drei und vier Wochen für das Verlangen) sind nicht modelliert.
* **Salzburg verlangt für das Volksbegehren eine Volksabstimmung (`nur_salzburg_mit_volksabstimmung_vor_vorlage`):** Der Gesetzesantrag von
  10 000 Stimmberechtigten muss „in einer Volksabstimmung angenommen“ sein, bevor die Landesregierung ihn dem Landtag vorlegt (Art 21 Abs 2).
* **Zwei Länder lassen eine Volksabstimmung nur bei hoher Beteiligung scheitern:** In Wien (Beteiligung von wenigstens der Hälfte) und Tirol
  (mehr als die Hälfte) entscheidet ein Beteiligungsquorum über die Ablehnung; sonst kommt es nur auf die Mehrheit an
  (`abstimmung_wien_tirol_beteiligungsquorum`). Im Burgenland und in Salzburg (Art 5 Abs 4: „unbedingte Mehrheit der gültig abgegebenen Stimmen“) gilt
  der Beschluss nur, wenn die Mehrheit dafür stimmt; die Steiermark nennt keine Regel im Verfassungstext.
* **Wien und Tirol im Grenzfall:** Bei genau der Hälfte Beteiligung kann ein Gesetzesbeschluss in Wien abgelehnt werden, in Tirol nicht
  (`wien_tirol_grenzfall`). Das ist der Unterschied zwischen „wenigstens der Hälfte“ und „mehr als 50 v.H.“.
* **Wo ein Verlangen der Volksabstimmung möglich ist, ist es in vier von sechs Ländern befristet:** sechs Wochen (Niederösterreich, Steiermark, Tirol),
  acht Wochen (Vorarlberg). Das Burgenland (12 000 Stimmberechtigte) und Salzburg (Mehrheit der Mitglieder des Landtages) nennen keine Frist; Kärnten,
  Oberösterreich und Wien kennen nur den Beschluss des Landtages. Das Modell prüft das Quorum, nicht die Frist (`verlangensfrist`).

**Annahmen:** (1) `Lage.wahlberechtigte` ist die Zahl, die der Verfassungstext des Landes als Bezugsgröße nennt (Wien und Oberösterreich:
bei der letzten Landtagswahl; Niederösterreich: aktuell Wahlberechtigte); wie sie festgestellt wird, ist nicht modelliert. (2) Bei einer
Mehrheitsabstimmung ohne Antwort für den Gleichstand liefert das Modell `gleichstandNichtGeregelt`; die Landesverfassung sagt dazu nichts.
(3) „Mehrheit der Mitglieder des Landtages“ ist mehr als die Hälfte der Mitglieder. (4) „Mehrheit der abgegebenen Stimmen“ (Burgenland Art 33 Abs 1, Vorarlberg
Art 35 Abs 3) und „Mehrheit der Abstimmenden“ (Wien § 131c Abs 3), jeweils ohne „gültigen“, zählt nur gültige Stimmen (`Ergebnis.dafuer`, `Ergebnis.dagegen`); ob ungültige Stimmen „abgegeben“ sind, sagt der Text nicht. (5) Die
Landesregierung als Weg zur Volksbefragung steht in `volksbefragung` überall, wo der Text sie nennt (Burgenland, Kärnten, Niederösterreich, Steiermark, Tirol, Vorarlberg); in
Oberösterreich, Salzburg und Wien nennt der Verfassungstext die Landesregierung als Weg zur Volksbefragung nicht (Volltextsuche nach „Befragung“ in den Verfassungstexten
dieser drei Länder, Review AP 160 a).

## Nicht modelliert

* Die Zulässigkeit (Gesetzentwurfsform, Ausschlüsse nach Gegenstand, Wartefristen nach Inkrafttreten, Dringlicherklärung), die Fristen für
  das Verlangen und für die zweite Stufe, der Einleitungsantrag im Burgenland (2 000), die Landesgesetze zu den Volksrechten und die
  Volksrechtegesetze, Volksbegehren in den Gemeinden (Wien § 112a Abs 3 WStV), die Teilvolksbefragung in Tirol (25 % in einem Landesteil),
  Volksabstimmungen über Verfassungsgesetze als Pflicht (Vorarlberg Art 35 Abs 2; Salzburg Art 23 Abs 2: Gesamtänderung der Landesverfassung immer,
  Teiländerung auf Verlangen eines Drittels der Mitglieder des Landtages, ein weiterer Weg zur Volksabstimmung nur für Verfassungsänderungen), die
  Gemeindeinitiative und das Initiativrecht in der Steiermark (Art 71, 73 Stmk. L-VG: Initiativen an die Landesregierung oder den Landtag, keine
  Volksbegehren), Teilnahme von Auslandsösterreichern und Unionsbürgern.
* Die Zahl der Wahlberechtigten selbst (Wählerevidenz); Wahlberechtigte sind hier ein Zahleneingabewert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Volksbegehren, Volksabstimmung, Volksbefragung und die zweite Stufe in den neun Landesverfassungen (Quoren als Zahl oder Hundertsatz, Abstimmungsregel, Beteiligungsquorum in Wien und Tirol) | `volksbegehren_absolutzahlen`, `volksbegehren_prozent`, `stufe2_nur_vier_laender`, `nur_salzburg_mit_volksabstimmung_vor_vorlage`, `abstimmung_wien_tirol_beteiligungsquorum`, `prozent_iff_mindestzahl`, `wien_tirol_grenzfall`, `pruefe_erreichtDurch`

namespace AustrianLawLean.Landesverfassung.Volksrechte

open Grundlagen
open Tabelle

/-- Ein Weg, ein Volksrecht auszulösen (die Antragsteller, nach dem Verfassungstext). -/
inductive Weg where
  /-- Mindestens `n` Wahlberechtigte (Stimmberechtigte). -/
  | personen (n : Nat)
  /-- Mindestens `p` v. H. der maßgeblichen Wahlberechtigten. -/
  | prozent (p : Nat)
  /-- Mehr als `p` v. H. der maßgeblichen Wahlberechtigten. -/
  | prozentMehrAls (p : Nat)
  /-- Mindestens `n` Gemeinden auf Grund von Gemeinderatsbeschlüssen; `einstimmig`: einstimmig gefasste Beschlüsse. -/
  | gemeinden (n : Nat) (einstimmig : Bool)
  /-- Die Stadt Innsbruck auf Grund von Gemeinderatsbeschlüssen (Tirol Art 37 Abs 1). -/
  | stadtInnsbruck
  /-- Der Landtag beschließt. -/
  | landtag
  /-- Die Mehrheit der Mitglieder des Landtages (mehr als die Hälfte). -/
  | landtagsmehrheit
  /-- Ein Bruchteil `zaehler/nenner` der Mitglieder des Landtages (zum Beispiel ein Drittel). -/
  | landtagsbruchteil (zaehler nenner : Nat)
  /-- Die Landesregierung beschließt (ordnet an, führt durch), ohne dass jemand es verlangt. -/
  | landesregierung
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines Verlangens (alle Zahlen fiktive Eingabewerte; Vorgabe 0 oder `false`). -/
structure Lage where
  /-- Die maßgebliche Zahl der Wahlberechtigten (nach der Bezugsgröße des Landes). -/
  wahlberechtigte : Nat := 0
  /-- Die Zahl der Unterstützer. -/
  unterstuetzer : Nat := 0
  /-- Die Zahl der Gemeinden mit Gemeinderatsbeschluss. -/
  gemeinden : Nat := 0
  /-- Davon mit einstimmigem Gemeinderatsbeschluss. -/
  gemeindenEinstimmig : Nat := 0
  /-- Hat die Stadt Innsbruck einen Gemeinderatsbeschluss gefasst? -/
  innsbruck : Bool := false
  /-- Die Zahl der Mitglieder des Landtages. -/
  landtagsmitglieder : Nat := 0
  /-- Die Zahl der Abgeordneten, die das Verlangen unterstützen. -/
  abgeordnete : Nat := 0
  /-- Hat der Landtag beschlossen? -/
  landtagBeschliesst : Bool := false
  /-- Hat die Landesregierung beschlossen? -/
  landesregierungBeschliesst : Bool := false
  deriving Repr

/-- Ist der Weg im Sachverhalt erfüllt? Prozent ohne Rundung: `p * W ≤ 100 * u`, mehr als: `p * W < 100 * u`. -/
def erreicht : Weg → Lage → Bool
  | .personen n, s => n ≤ s.unterstuetzer
  | .prozent p, s => p * s.wahlberechtigte ≤ 100 * s.unterstuetzer
  | .prozentMehrAls p, s => p * s.wahlberechtigte < 100 * s.unterstuetzer
  | .gemeinden n true, s => n ≤ s.gemeindenEinstimmig
  | .gemeinden n false, s => n ≤ s.gemeinden
  | .stadtInnsbruck, s => s.innsbruck
  | .landtag, s => s.landtagBeschliesst
  | .landtagsmehrheit, s => s.landtagsmitglieder < 2 * s.abgeordnete
  | .landtagsbruchteil z n, s => z * s.landtagsmitglieder ≤ n * s.abgeordnete
  | .landesregierung, s => s.landesregierungBeschliesst

/-- Das Ergebnis der Prüfung eines Verlangens: drei Ausgänge. -/
inductive Verlangensurteil where
  /-- Das Land regelt dieses Volksrecht nicht im Verfassungstext. -/
  | nichtGeregelt
  /-- Kein Weg ist erfüllt. -/
  | nichtErreicht
  /-- Der erste erfüllte Weg der Tabelle. -/
  | erreichtDurch (w : Weg)
  deriving DecidableEq, Repr

/-- Prüft die Wege einer Zelle gegen einen Sachverhalt. -/
def pruefe (z : Zelle (List Weg)) (s : Lage) : Verlangensurteil :=
  match z.wert with
  | none => .nichtGeregelt
  | some ws =>
    match ws.find? (fun w => erreicht w s) with
    | some w => .erreichtDurch w
    | none => .nichtErreicht

/-! ## Tabellen -/

/-- Wege zum Volksbegehren (Antrag auf ein Landesgesetz). -/
def volksbegehren : Land → Zelle (List Weg)
  | .burgenland => zelle (some [.personen 6000, .gemeinden 10 true, .gemeinden 18 false]) "Art 30 Abs 1 Bgld. L-VG" "LBG40016829" 2015 7 9
  | .kaernten => zelle (some [.personen 7500]) "Art 31 Abs 2 K-LVG" "LKT40011475" 2017 6 30
  | .niederoesterreich => zelle (some [.personen 25000, .gemeinden 50 false]) "Art 26 Abs 2 NÖ LV 1979" "LNO40029398" 2018 8 1
  | .oberoesterreich => zelle (some [.prozent 2]) "Art 59 Abs 3 Oö. L-VG (Bürgerinnen- und Bürger-Initiative)" "LOO40016970" 2015 10 23
  | .salzburg => zelle (some [.personen 10000]) "Art 21 Abs 2 Sbg. L-VG 1999" "LSB12014072" 1999 4 27
  | .steiermark => zelle (some [.personen 17000]) "Art 69 Abs 3 Stmk. L-VG 2010" "LST40003821" 2010 10 20
  | .tirol => zelle (some [.personen 7500, .gemeinden 40 false, .stadtInnsbruck]) "Art 37 Abs 1 Tiroler Landesordnung 1989" "LTI40025296" 1999 3 30
  | .vorarlberg => zelle (some [.personen 5000, .gemeinden 10 false]) "Art 33 Abs 4 Vlbg. LV" "LVB40000059" 2012 1 20
  | .wien => zelle (some [.prozent 5]) "§ 131b Abs 1 WStV" "LWI40005779" 2014 1 1

/-- Wege, eine Volksabstimmung über einen Gesetzesbeschluss des Landtages herbeizuführen (Verlangen oder Beschluss). -/
def volksabstimmung : Land → Zelle (List Weg)
  | .burgenland => zelle (some [.landtag, .personen 12000]) "Art 33 Abs 1 Bgld. L-VG" "LBG40005499" 2005 7 26
  | .kaernten => zelle (some [.landtag]) "Art 34 Abs 1 K-LVG" "LKT40007630" 2012 8 14
  | .niederoesterreich => zelle (some [.landtagsmehrheit, .personen 25000, .gemeinden 50 false]) "Art 27 Abs 1 NÖ LV 1979" "LNO40029399" 2018 8 1
  | .oberoesterreich => zelle (some [.landtag]) "Art 60 Abs 1 Oö. L-VG" "LOO40013489" 2013 2 16
  | .salzburg => zelle (some [.landtag, .landtagsmehrheit]) "Art 22 Abs 4 Sbg. L-VG 1999" "LSB40014699" 2013 3 1
  | .steiermark => zelle (some [.landtag, .personen 50000, .gemeinden 50 false]) "Art 72 Abs 1 Stmk. L-VG 2010" "LST40017342" 2015 1 1
  | .tirol => zelle (some [.landtag, .personen 7500, .gemeinden 40 false]) "Art 39 Abs 1 Tiroler Landesordnung 1989" "LTI40047248" 2022 3 26
  | .vorarlberg => zelle (some [.personen 10000, .gemeinden 10 false, .landtagsmehrheit, .landtag]) "Art 35 Abs 1 Vlbg. LV" "LVB40000019" 1999 2 26
  | .wien => zelle (some [.landtag]) "§ 131c Abs 1 WStV" "LWI40005780" 2014 1 1

/-- Wege zur Volksbefragung auf Landesebene (die Landesregierung zählt als Weg, wo der Text sie ausdrücklich nennt: Burgenland Art 67 Abs 1 und
    Kärnten Art 43 Abs 1 „kann […] anordnen“, Niederösterreich Art 47a Abs 1 „kann […] abhalten“, Tirol Art 60 Abs 1 „kann […] durchführen“, Vorarlberg Art 58 Abs 2 lit d und Steiermark Art 74 Abs 2 Z 4
    „beschlossen“). Oberösterreich (nur als zweite Stufe) und Wien (nur Gemeinde, § 112a Abs 3 WStV): `none`. -/
def volksbefragung : Land → Zelle (List Weg)
  | .burgenland => zelle (some [.personen 6000, .landesregierung]) "Art 67 Abs 1, 2 Bgld. L-VG" "LBG40005506" 2005 7 26
  | .kaernten => zelle (some [.landtag, .landtagsbruchteil 1 3, .personen 7500, .landesregierung]) "Art 43 Abs 1, 2 K-LVG" "LKT40011479" 2017 6 30
  | .niederoesterreich => zelle (some [.personen 25000, .gemeinden 50 false, .landtag, .landesregierung]) "Art 47a Abs 1, 2 NÖ LV 1979" "LNO40029424" 2018 8 1
  | .oberoesterreich => zelle none "Art 59 Abs 5, 6 Oö. L-VG (nur als zweite Stufe)" "LOO40016970" 2015 10 23
  | .salzburg => zelle (some [.landtagsbruchteil 1 3]) "Art 29 Abs 3 Sbg. L-VG 1999 (Näheres Landesgesetz, Art 5 Abs 1)" "LSB12014080" 1999 4 27
  | .steiermark => zelle (some [.personen 17000, .landtag, .landtagsbruchteil 1 3, .landesregierung, .gemeinden 50 false]) "Art 74 Abs 2 Stmk. L-VG 2010" "LST40017343" 2015 1 1
  | .tirol => zelle (some [.landtag, .personen 7500, .gemeinden 40 false, .landesregierung]) "Art 60 Abs 1, 2 Tiroler Landesordnung 1989" "LTI40052229" 2025 5 10
  | .vorarlberg => zelle (some [.personen 5000, .gemeinden 10 false, .landtag, .landesregierung]) "Art 58 Abs 2 Vlbg. LV" "LVB40000066" 2009 6 26
  | .wien => zelle none "Landesebene nicht in der WStV (§ 112a Abs 3 gilt für die Gemeinde)" "LWI40005741" 2014 1 1

/-- Die Frist in Wochen, binnen der die Volksabstimmung nach Fassung des Gesetzesbeschlusses verlangt werden muss (`none`: keine Frist
    im Verfassungstext oder kein Verlangen). Nur die Zahl, die Prüfung des Zeitpunkts ist nicht modelliert. -/
def verlangensfrist : Land → Zelle Nat
  | .burgenland => zelle none "Art 33 Abs 1 Bgld. L-VG (schriftlich verlangt, keine Frist)" "LBG40005499" 2005 7 26
  | .kaernten => zelle none "Art 34 K-LVG (nur Beschluss des Landtages)" "LKT40007630" 2012 8 14
  | .niederoesterreich => zelle (some 6) "Art 27 Abs 1 NÖ LV 1979" "LNO40029399" 2018 8 1
  | .oberoesterreich => zelle none "Art 60 Oö. L-VG (nur Beschluss des Landtages)" "LOO40013489" 2013 2 16
  | .salzburg => zelle none "Art 22 Abs 4 Sbg. L-VG 1999 (keine Frist)" "LSB40014699" 2013 3 1
  | .steiermark => zelle (some 6) "Art 72 Abs 1 Z 2 Stmk. L-VG 2010" "LST40017342" 2015 1 1
  | .tirol => zelle (some 6) "Art 39 Abs 1 Tiroler Landesordnung 1989" "LTI40047248" 2022 3 26
  | .vorarlberg => zelle (some 8) "Art 35 Abs 1 Vlbg. LV" "LVB40000019" 1999 2 26
  | .wien => zelle none "§ 131c Abs 1 WStV (nur Beschluss des Landtages)" "LWI40005780" 2014 1 1

/-- Ob das Volksbegehren in Salzburg selbst eine Volksabstimmung braucht, bevor es dem Landtag vorgelegt wird (Art 21 Abs 2); in den
    anderen Ländern verlangt der Verfassungstext das nicht. -/
def begehrenBrauchtAbstimmung : Land → Zelle Bool
  | .burgenland => zelle (some false) "Art 30 Bgld. L-VG" "LBG40016829" 2015 7 9
  | .kaernten => zelle (some false) "Art 31 K-LVG" "LKT40011475" 2017 6 30
  | .niederoesterreich => zelle (some false) "Art 26 NÖ LV 1979" "LNO40029398" 2018 8 1
  | .oberoesterreich => zelle (some false) "Art 59 Oö. L-VG" "LOO40016970" 2015 10 23
  | .salzburg => zelle (some true) "Art 21 Abs 2 Sbg. L-VG 1999" "LSB12014072" 1999 4 27
  | .steiermark => zelle (some false) "Art 69 Stmk. L-VG 2010" "LST40003821" 2010 10 20
  | .tirol => zelle (some false) "Art 37 Tiroler Landesordnung 1989" "LTI40025296" 1999 3 30
  | .vorarlberg => zelle (some false) "Art 33 Vlbg. LV" "LVB40000059" 2012 1 20
  | .wien => zelle (some false) "§ 131b WStV" "LWI40005779" 2014 1 1

/-- Prüfung des Verlangens eines Volksbegehrens (nur das Quorum; in Salzburg braucht das Volksbegehren zusätzlich eine angenommene Volksabstimmung,
    bevor es dem Landtag vorgelegt wird, `begehrenBrauchtAbstimmung`). -/
def volksbegehrenUrteil (l : Land) (s : Lage) : Verlangensurteil := pruefe (volksbegehren l) s

/-- Prüfung des Verlangens einer Volksabstimmung. -/
def volksabstimmungUrteil (l : Land) (s : Lage) : Verlangensurteil := pruefe (volksabstimmung l) s

/-- Prüfung des Verlangens einer Volksbefragung. -/
def volksbefragungUrteil (l : Land) (s : Lage) : Verlangensurteil := pruefe (volksbefragung l) s

/-! ## Zweite Stufe: Volksbegehren, dem der Landtag nicht entspricht -/

/-- Was nach einer zu großen Unterstützung eines Volksbegehrens folgt, wenn der Landtag nicht entspricht. -/
inductive Folge where
  /-- Das Volksbegehren wird einer Volksabstimmung unterzogen. -/
  | volksabstimmung
  /-- Das Volksbegehren wird einer Volksbefragung unterzogen. -/
  | volksbefragung
  deriving DecidableEq, Repr

/-- Die zweite Stufe: ab welcher Unterstützung und mit welcher Folge. -/
structure Stufe2 where
  /-- Die Schwelle (Zahl oder Hundertsatz). -/
  schwelle : Weg
  /-- Die Folge. -/
  folge : Folge
  deriving DecidableEq, Repr

/-- Die zweite Stufe in den vier Ländern, die sie haben. -/
def stufe2 : Land → Zelle Stufe2
  | .burgenland => zelle none "Art 30 Bgld. L-VG (keine zweite Stufe)" "LBG40016829" 2015 7 9
  | .kaernten => zelle none "Art 31 K-LVG (keine zweite Stufe)" "LKT40011475" 2017 6 30
  | .niederoesterreich => zelle (some ⟨.prozentMehrAls 10, .volksbefragung⟩) "Art 47a Abs 3 NÖ LV 1979" "LNO40029424" 2018 8 1
  | .oberoesterreich => zelle (some ⟨.prozent 4, .volksbefragung⟩) "Art 59 Abs 5 Oö. L-VG" "LOO40016970" 2015 10 23
  | .salzburg => zelle none "Art 21 Abs 2 Sbg. L-VG 1999 (keine zweite Stufe)" "LSB12014072" 1999 4 27
  | .steiermark => zelle (some ⟨.personen 50000, .volksabstimmung⟩) "Art 70 Abs 1 Stmk. L-VG 2010" "LST40003822" 2011 3 1
  | .tirol => zelle none "Art 37 Tiroler Landesordnung 1989 (keine zweite Stufe)" "LTI40025296" 1999 3 30
  | .vorarlberg => zelle (some ⟨.prozent 10, .volksabstimmung⟩) "Art 33 Abs 5 Vlbg. LV" "LVB40000059" 2012 1 20
  | .wien => zelle none "§ 131b WStV (keine zweite Stufe)" "LWI40005779" 2014 1 1

/-- Das Ergebnis der zweiten Stufe: vier Ausgänge. -/
inductive Stufe2Urteil where
  /-- Das Land hat keine zweite Stufe. -/
  | nichtGeregelt
  /-- Der Landtag hat dem Volksbegehren entsprochen: Es folgt nichts. -/
  | landtagEntsprochen
  /-- Der Landtag hat nicht entsprochen, aber die Unterstützung reicht für die zweite Stufe nicht. -/
  | schwelleNichtErreicht
  /-- Die zweite Stufe ist ausgelöst. -/
  | ausgeloest (f : Folge)
  deriving DecidableEq, Repr

/-- Rechenregel zur zweiten Stufe: Entspricht der Landtag nicht und erreicht die Unterstützung die Schwelle, so folgt Volksabstimmung
    beziehungsweise Volksbefragung (ohne Fristen; die Voraussetzung, dass der Bevollmächtigte das Verlangen stellt, ist nicht modelliert). -/
def stufe2Urteil (l : Land) (s : Lage) (landtagEntspricht : Bool) : Stufe2Urteil :=
  match (stufe2 l).wert with
  | none => .nichtGeregelt
  | some st =>
    if landtagEntspricht then .landtagEntsprochen
    else if erreicht st.schwelle s then .ausgeloest st.folge
    else .schwelleNichtErreicht

/-! ## Ergebnis einer Volksabstimmung -/

/-- Der Ausgang einer Volksabstimmung über einen Gesetzesbeschluss des Landtages. -/
structure Ergebnis where
  /-- Die Zahl der Stimmberechtigten. -/
  stimmberechtigte : Nat
  /-- Die Zahl der Teilnehmer (alle abgegebenen Stimmen, auch ungültige). -/
  teilgenommen : Nat
  /-- Gültige Stimmen für den Gesetzesbeschluss. -/
  dafuer : Nat
  /-- Gültige Stimmen gegen den Gesetzesbeschluss. -/
  dagegen : Nat
  deriving Repr

/-- Wie der Verfassungstext das Ergebnis bestimmt. -/
inductive Abstimmungsregel where
  /-- Die Mehrheit der abgegebenen (gültigen) Stimmen entscheidet (Kärnten, Niederösterreich, Oberösterreich: „gültigen“; Vorarlberg sagt nur „abgegebenen
      Stimmen“, das Modell zählt auch dort die gültigen: Annahme 4). -/
  | mehrheitEntscheidet
  /-- Der Gesetzesbeschluss ist nur angenommen, wenn die Mehrheit dafür stimmt (Burgenland; Salzburg: Art 5 Abs 4 „unbedingte Mehrheit“, bei
      Gleichstand also nicht angenommen). -/
  | zustimmungNoetig
  /-- Abgelehnt ist er nur bei Beteiligung von wenigstens der Hälfte (`strikt = false`, Wien) beziehungsweise mehr als der Hälfte
      (`strikt = true`, Tirol) der Stimmberechtigten und Mehrheit der Stimmen dagegen. -/
  | ablehnungBeiBeteiligung (strikt : Bool)
  /-- Der Verfassungstext sagt nicht, wann ein Gesetzesbeschluss abgelehnt ist (Steiermark). -/
  | keineRegelImText
  deriving DecidableEq, Repr

/-- Die Abstimmungsregeln der neun Landesverfassungen. -/
def abstimmungsregel : Land → Zelle Abstimmungsregel
  | .burgenland => zelle (some .zustimmungNoetig) "Art 33 Abs 1 Bgld. L-VG" "LBG40005499" 2005 7 26
  | .kaernten => zelle (some .mehrheitEntscheidet) "Art 34 Abs 2 K-LVG" "LKT40007630" 2012 8 14
  | .niederoesterreich => zelle (some .mehrheitEntscheidet) "Art 28 Abs 1 NÖ LV 1979" "LNO40029400" 2018 8 1
  | .oberoesterreich => zelle (some .mehrheitEntscheidet) "Art 60 Abs 4 Oö. L-VG" "LOO40013489" 2013 2 16
  | .salzburg => zelle (some .zustimmungNoetig) "Art 5 Abs 4 Sbg. L-VG 1999" "LSB40018519" 2016 4 8
  | .steiermark => zelle (some .keineRegelImText) "Art 72 Abs 7 Stmk. L-VG 2010" "LST40017342" 2015 1 1
  | .tirol => zelle (some (.ablehnungBeiBeteiligung true)) "Art 39 Abs 4 Tiroler Landesordnung 1989" "LTI40047248" 2022 3 26
  | .vorarlberg => zelle (some .mehrheitEntscheidet) "Art 35 Abs 3 Vlbg. LV" "LVB40000019" 1999 2 26
  | .wien => zelle (some (.ablehnungBeiBeteiligung false)) "§ 131c Abs 3 WStV" "LWI40005780" 2014 1 1

/-- Das Ergebnis der Abstimmung: vier Ausgänge. -/
inductive Abstimmungsfolge where
  /-- Der Gesetzesbeschluss ist angenommen und wird kundgemacht. -/
  | angenommen
  /-- Der Gesetzesbeschluss ist abgelehnt, die Kundmachung unterbleibt. -/
  | abgelehnt
  /-- Gleichstand bei Mehrheitsentscheidung: Der Verfassungstext sagt nichts. -/
  | gleichstandNichtGeregelt
  /-- Der Verfassungstext enthält keine Regel. -/
  | keineRegelImText
  deriving DecidableEq, Repr

/-- Rechenregel: Ausgang einer Volksabstimmung nach der Abstimmungsregel (Kreuzmultiplikation statt Rundung bei der Hälfte). -/
def abstimmungsfolge (l : Land) (e : Ergebnis) : Abstimmungsfolge :=
  match (abstimmungsregel l).wert with
  | none => .keineRegelImText
  | some .keineRegelImText => .keineRegelImText
  | some .mehrheitEntscheidet =>
    if e.dagegen < e.dafuer then .angenommen
    else if e.dafuer < e.dagegen then .abgelehnt
    else .gleichstandNichtGeregelt
  | some .zustimmungNoetig => if e.dagegen < e.dafuer then .angenommen else .abgelehnt
  | some (.ablehnungBeiBeteiligung strikt) =>
    let beteiligt := if strikt then e.stimmberechtigte < 2 * e.teilgenommen else e.stimmberechtigte ≤ 2 * e.teilgenommen
    if beteiligt && e.dafuer < e.dagegen then .abgelehnt else .angenommen

/-! ## Sätze über die Tabellen -/

/-- Das Volksbegehren steht in jedem Land im Verfassungstext. -/
theorem volksbegehren_in_jedem_land_geregelt (l : Land) : (volksbegehren l).geregelt = true := by
  cases l <;> rfl

/-- Die Volksabstimmung über Gesetzesbeschlüsse steht in jedem Land im Verfassungstext. -/
theorem volksabstimmung_in_jedem_land_geregelt (l : Land) : (volksabstimmung l).geregelt = true := by
  cases l <;> rfl

/-- Nur Oberösterreich (als zweite Stufe) und Wien (Landesebene) haben keine Volksbefragung im Verfassungstext auf Landesebene. -/
theorem wien_keine_landesvolksbefragung (l : Land) :
    (volksbefragung l).wert = none ↔ l = .wien ∨ l = .oberoesterreich := by
  cases l <;> simp [volksbefragung, zelle]

/-- Die absoluten Zahlen der Volksbegehren in den sieben Ländern mit fester Zahl liegen zwischen 5 000 und 25 000 (erste Zahl der Liste). -/
theorem volksbegehren_absolutzahlen (l : Land) (n : Nat) (rest : List Weg)
    (h : (volksbegehren l).wert = some (.personen n :: rest)) : 5000 ≤ n ∧ n ≤ 25000 := by
  cases l <;> simp [volksbegehren, zelle] at h <;> (obtain ⟨h1, -⟩ := h; omega)

/-- Nur Wien und Oberösterreich legen das Quorum des Volksbegehrens als Hundertsatz fest. -/
theorem volksbegehren_prozent (l : Land) :
    (∃ p, (volksbegehren l).wert = some [.prozent p]) ↔ l = .wien ∨ l = .oberoesterreich := by
  cases l <;> simp [volksbegehren, zelle]

/-- Nur vier Länder haben eine zweite Stufe: Niederösterreich, Oberösterreich, Steiermark und Vorarlberg. -/
theorem stufe2_nur_vier_laender (l : Land) :
    (stufe2 l).geregelt = true ↔ l = .niederoesterreich ∨ l = .oberoesterreich ∨ l = .steiermark ∨ l = .vorarlberg := by
  cases l <;> simp [stufe2, zelle, Zelle.geregelt]

/-- Nur Salzburg verlangt für das Volksbegehren selbst eine Volksabstimmung. -/
theorem nur_salzburg_mit_volksabstimmung_vor_vorlage (l : Land) :
    (begehrenBrauchtAbstimmung l).wert = some true ↔ l = .salzburg := by
  cases l <;> simp [begehrenBrauchtAbstimmung, zelle]

/-- In jedem Land außer Niederösterreich kann der Landtag selbst die Volksabstimmung über einen Gesetzesbeschluss beschließen; in
    Niederösterreich braucht es die Mehrheit seiner Mitglieder als Verlangen. -/
theorem landtag_loest_volksabstimmung_aus (l : Land) (h : l ≠ .niederoesterreich) :
    ∃ ws, (volksabstimmung l).wert = some ws ∧ Weg.landtag ∈ ws := by
  cases l <;> simp_all [volksabstimmung, zelle]

/-- Das Beteiligungsquorum für die Ablehnung hat nur Wien und Tirol. -/
theorem abstimmung_wien_tirol_beteiligungsquorum (l : Land) :
    (∃ b, (abstimmungsregel l).wert = some (.ablehnungBeiBeteiligung b)) ↔ l = .wien ∨ l = .tirol := by
  cases l <;> simp [abstimmungsregel, zelle]

/-! ## Sätze über die Rechenregeln -/

/-- Der Hundertsatz ohne Rundung ist gleichwertig mit der aufgerundeten Mindestzahl `⌈p * W / 100⌉ ≤ u`. -/
theorem prozent_iff_mindestzahl (p W u : Nat) : p * W ≤ 100 * u ↔ (p * W + 99) / 100 ≤ u := by
  omega

/-- Mehr Unterstützer lassen ein erreichtes Quorum erreicht bleiben (Personenzahl und Hundertsatz). -/
theorem erreicht_monoton_unterstuetzer (w : Weg) (s : Lage) (k : Nat)
    (h : erreicht w s = true) (hw : (∃ n, w = .personen n) ∨ (∃ p, w = .prozent p) ∨ (∃ p, w = .prozentMehrAls p)) :
    erreicht w { s with unterstuetzer := s.unterstuetzer + k } = true := by
  rcases hw with ⟨n, rfl⟩ | ⟨p, rfl⟩ | ⟨p, rfl⟩ <;> simp [erreicht] at h ⊢ <;> omega

/-- `pruefe` ist treu: `erreichtDurch w` heißt, dass `w` in der Tabelle steht und im Sachverhalt erfüllt ist. -/
theorem pruefe_erreichtDurch (z : Zelle (List Weg)) (s : Lage) (w : Weg) (h : pruefe z s = .erreichtDurch w) :
    (∃ ws, z.wert = some ws ∧ w ∈ ws) ∧ erreicht w s = true := by
  unfold pruefe at h
  cases hz : z.wert with
  | none => simp [hz] at h
  | some ws =>
    simp only [hz] at h
    cases hf : ws.find? (fun w => erreicht w s) with
    | none => simp [hf] at h
    | some w' =>
      simp only [hf, Verlangensurteil.erreichtDurch.injEq] at h
      subst h
      exact ⟨⟨ws, rfl, List.mem_of_find?_eq_some hf⟩, by simpa using List.find?_some hf⟩

/-- Gegenstück: Ein erfülltes Verlangen auf einem Weg der Tabelle wird nicht als `nichtErreicht` oder `nichtGeregelt` beurteilt. -/
theorem pruefe_erfuellt (z : Zelle (List Weg)) (s : Lage) (ws : List Weg) (hz : z.wert = some ws) (w : Weg) (hw : w ∈ ws)
    (he : erreicht w s = true) : ∃ w', pruefe z s = .erreichtDurch w' := by
  unfold pruefe
  simp only [hz]
  cases hf : ws.find? (fun w => erreicht w s) with
  | some w' => exact ⟨w', rfl⟩
  | none =>
    have := List.find?_eq_none.mp hf w hw
    simp [he] at this

/-- Wien und Tirol im Grenzfall: Bei genau der Hälfte Beteiligung (50 000 von 100 000) und Mehrheit dagegen ist ein Gesetzesbeschluss
    in Wien abgelehnt (wenigstens die Hälfte), in Tirol nicht (mehr als die Hälfte). -/
theorem wien_tirol_grenzfall :
    abstimmungsfolge .wien ⟨100000, 50000, 20000, 30000⟩ = .abgelehnt ∧
    abstimmungsfolge .tirol ⟨100000, 50000, 20000, 30000⟩ = .angenommen := by
  decide

/-! ## Beispiele (fiktive Zahlen) -/

/-- Wien: Bei 1 200 000 bei der letzten Landtagswahl Wahlberechtigten braucht ein Volksbegehren 60 000 Unterstützer (5 %). -/
example : volksbegehrenUrteil .wien { wahlberechtigte := 1200000, unterstuetzer := 60000 } = .erreichtDurch (.prozent 5) := by decide
example : volksbegehrenUrteil .wien { wahlberechtigte := 1200000, unterstuetzer := 59999 } = .nichtErreicht := by decide

/-- Oberösterreich bei derselben Zahl: 2 % sind 24 000. -/
example : volksbegehrenUrteil .oberoesterreich { wahlberechtigte := 1200000, unterstuetzer := 24000 } = .erreichtDurch (.prozent 2) := by decide

/-- Burgenland: Zehn Gemeinden mit einstimmigem Beschluss reichen, neun nicht, auch wenn 17 Gemeinden mit nicht einstimmigem Beschluss
    dahinterstehen (18 wären nötig). -/
example : volksbegehrenUrteil .burgenland { gemeinden := 12, gemeindenEinstimmig := 10 } = .erreichtDurch (.gemeinden 10 true) := by decide
example : volksbegehrenUrteil .burgenland { gemeinden := 17, gemeindenEinstimmig := 9 } = .nichtErreicht := by decide

/-- Alle drei Ausgänge des Verlangensurteils kommen vor (Nicht-Leerheit). -/
theorem verlangensurteil_drei_ausgaenge :
    (∃ l s, volksbegehrenUrteil l s = .nichtErreicht) ∧ (∃ l s w, volksbefragungUrteil l s = .erreichtDurch w) ∧
    (∃ l s, volksbefragungUrteil l s = .nichtGeregelt) :=
  ⟨⟨.wien, { wahlberechtigte := 1200000, unterstuetzer := 59999 }, by decide⟩,
   ⟨.steiermark, { unterstuetzer := 17000 }, .personen 17000, by decide⟩,
   ⟨.wien, {}, by decide⟩⟩

/-- Kärnten: Ein Drittel von 36 Mitgliedern sind zwölf; elf Abgeordnete verlangen nicht genug, zwölf schon. -/
example : volksbefragungUrteil .kaernten { landtagsmitglieder := 36, abgeordnete := 11 } = .nichtErreicht := by decide
example : volksbefragungUrteil .kaernten { landtagsmitglieder := 36, abgeordnete := 12 } = .erreichtDurch (.landtagsbruchteil 1 3) := by decide

/-- Niederösterreich: Die Mehrheit von 56 Mitgliedern sind 29; 28 reichen nicht. -/
example : volksabstimmungUrteil .niederoesterreich { landtagsmitglieder := 56, abgeordnete := 28 } = .nichtErreicht := by decide
example : volksabstimmungUrteil .niederoesterreich { landtagsmitglieder := 56, abgeordnete := 29 } = .erreichtDurch .landtagsmehrheit := by decide

/-- Zweite Stufe: Steiermark (50 000), Niederösterreich (mehr als 10 %), Wien (keine). -/
example : stufe2Urteil .steiermark { unterstuetzer := 50000 } false = .ausgeloest .volksabstimmung := by decide
example : stufe2Urteil .steiermark { unterstuetzer := 49999 } false = .schwelleNichtErreicht := by decide
example : stufe2Urteil .steiermark { unterstuetzer := 50000 } true = .landtagEntsprochen := by decide
example : stufe2Urteil .niederoesterreich { wahlberechtigte := 1000000, unterstuetzer := 100000 } false = .schwelleNichtErreicht := by decide
example : stufe2Urteil .niederoesterreich { wahlberechtigte := 1000000, unterstuetzer := 100001 } false = .ausgeloest .volksbefragung := by decide
example : stufe2Urteil .wien { wahlberechtigte := 1000000, unterstuetzer := 900000 } false = .nichtGeregelt := by decide

/-- Alle vier Ausgänge der zweiten Stufe kommen vor (Nicht-Leerheit). -/
theorem stufe2urteil_vier_ausgaenge :
    (∃ l s, stufe2Urteil l s false = .nichtGeregelt) ∧ (∃ l s, stufe2Urteil l s true = .landtagEntsprochen) ∧
    (∃ l s, stufe2Urteil l s false = .schwelleNichtErreicht) ∧ (∃ l s f, stufe2Urteil l s false = .ausgeloest f) :=
  ⟨⟨.wien, {}, by decide⟩, ⟨.steiermark, {}, by decide⟩, ⟨.steiermark, { unterstuetzer := 49999 }, by decide⟩,
   ⟨.steiermark, { unterstuetzer := 50000 }, .volksabstimmung, by decide⟩⟩

/-- Burgenland: Zustimmung nötig. 51 000 dafür, 50 000 dagegen: angenommen; Gleichstand: abgelehnt. -/
example : abstimmungsfolge .burgenland ⟨300000, 101000, 51000, 50000⟩ = .angenommen := by decide
example : abstimmungsfolge .burgenland ⟨300000, 100000, 50000, 50000⟩ = .abgelehnt := by decide

/-- Salzburg: unbedingte Mehrheit nötig; Gleichstand: abgelehnt, eine Stimme mehr: angenommen. -/
example : abstimmungsfolge .salzburg ⟨300000, 100000, 50000, 50000⟩ = .abgelehnt := by decide
example : abstimmungsfolge .salzburg ⟨300000, 101000, 50001, 50000⟩ = .angenommen := by decide

/-- Kärnten: Mehrheit entscheidet; Gleichstand ist nicht geregelt. -/
example : abstimmungsfolge .kaernten ⟨300000, 100000, 50000, 50000⟩ = .gleichstandNichtGeregelt := by decide
example : abstimmungsfolge .kaernten ⟨300000, 100000, 40000, 60000⟩ = .abgelehnt := by decide

/-- Wien: Mehrheit dagegen, aber Beteiligung nur ein Drittel: nicht abgelehnt, also angenommen. -/
example : abstimmungsfolge .wien ⟨300000, 100000, 40000, 60000⟩ = .angenommen := by decide

/-- Steiermark: keine Regel im Verfassungstext. -/
example : abstimmungsfolge .steiermark ⟨300000, 100000, 40000, 60000⟩ = .keineRegelImText := by decide

/-- Alle vier Ausgänge der Abstimmungsfolge kommen vor (Nicht-Leerheit). -/
theorem abstimmungsfolge_vier_ausgaenge :
    (∃ l e, abstimmungsfolge l e = .angenommen) ∧ (∃ l e, abstimmungsfolge l e = .abgelehnt) ∧
    (∃ l e, abstimmungsfolge l e = .gleichstandNichtGeregelt) ∧ (∃ l e, abstimmungsfolge l e = .keineRegelImText) :=
  ⟨⟨.burgenland, ⟨300000, 101000, 51000, 50000⟩, by decide⟩, ⟨.burgenland, ⟨300000, 100000, 50000, 50000⟩, by decide⟩,
   ⟨.kaernten, ⟨300000, 100000, 50000, 50000⟩, by decide⟩, ⟨.steiermark, ⟨300000, 100000, 40000, 60000⟩, by decide⟩⟩

end AustrianLawLean.Landesverfassung.Volksrechte

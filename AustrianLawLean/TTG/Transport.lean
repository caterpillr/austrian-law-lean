import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiertransportgesetz 2007: Höchstdauer, Transportfähigkeit, Ausnahmen und Strafrahmen (TTG 2007)

Keine Rechtsauskunft. Siehe README.

Vorausgesetzt wird in allen Funktionen, dass der Transport in den Geltungsbereich fällt (§ 1: in Verbindung mit einer wirtschaftlichen Tätigkeit).

Fassung: RIS, Bundesrecht, geltende Fassung vom 23. Dezember 2026, Tiertransportgesetz 2007, BGBl. I Nr. 54/2007, zuletzt geändert durch
BGBl. I Nr. 130/2022 (Gesetzesnummer 20005398). Dokumentnummern: Gesamtfassung `NOR40245954`; § 18 `NOR40245958`; § 19 `NOR40089268`;
§ 20a `NOR40245963`; § 21 `NOR40245959`; § 24 `NOR40245960`; Anlage 2 `NOR40245966`.

## Geltungsbeginn

Das Gesetz gilt seit 1. August 2007 (§ 24 Abs 1). Frühere Fassungen, am 23. Dezember 2026 im RIS nachgelesen:

* § 20a gab es vor dem 1. September 2022 nicht (§ 24 Abs 10; die Gesamtfassung zum 31. August 2022 führt nur § 20). Die Funktionen zu § 20a
  antworten für frühere Tage `offen` (Unionsrecht und anderes Recht sind nicht modelliert). Die Kälberregel des § 20a Abs 1 Satz 2 gilt seit
  1. Jänner 2025.
* § 21 Abs 1 in der früheren Fassung (`NOR40089270`): Ziffer 29 stand bei bis zu 3 500 Euro, und für die Ziffern 1, 3, 7, 17, 20, 21 und 26 gab es
  keinen Mindestbetrag. `strafklasseAm` und `mindeststrafeAm` geben für diese Zeit nichts aus (`none`).
* § 18 in der früheren Fassung (`NOR40089267`): dieselben Zahlen; Abs 2 Satz 2 verwies auf die ‚in Abs. 1 angeführten‘ Dauer statt auf die des
  ersten Satzes. Die Lesart des Modells wendet die Zahlen seit 1. August 2007 an.
* § 19 (`NOR40089268`) ist unverändert.

## Modellierte Bestimmungen

* **§ 18 Abs 1 TTG (Schlachttiere, Inland):** „Im Sinne von Art. 1 Abs. 3 der Verordnung (EG) Nr. 1/2005 wird für Schlachttiere eine
  Beförderungsdauer für innerösterreichische Transporte, bei denen Versand- und Bestimmungsort in Österreich liegen, von 4,5 Stunden festgelegt.
  Wenn es aus geographischen, strukturellen Gründen oder aufgrund von aufrechten Verträgen notwendig ist, darf die Beförderungsdauer auf maximal
  8 oder im Falle von Transporten, bei denen aufgrund kraftfahrrechtlicher Bestimmungen Lenkerpausen einzuhalten sind, auf 8,5 Stunden verlängert
  werden.“
* **§ 18 Abs 2 TTG (Nutz- und Zuchttiere sowie Legehennen am Ende ihrer Nutzungsdauer, die für die Schlachtung vorgesehen sind):** „… eine Höchstbeförderungsdauer … von acht Stunden
  festgelegt. Im Einzelfall ist, wenn es aufgrund der geographischen Gegebenheiten unumgänglich ist, eine Verlängerung … auf maximal zehn Stunden
  zulässig.“
* **§ 19 TTG (Ausnahme über acht Stunden):** „Im Falle von Beförderungen im Inland oder aus dem Inland in einen benachbarten Mitgliedstaat der
  Europäischen Union können Straßentransportmittel, für die Erleichterungen gemäß Art. 18 Abs. 4 der Verordnung (EG) Nr. 1/2005 gestattet sind,
  verwendet werden, wenn sichergestellt ist, dass der letzte Bestimmungsort in maximal zehn Stunden erreicht werden kann.“
* **§ 20a Abs 1 TTG (Transportfähigkeit für die Ausfuhr):** „… für Transporte, bei denen der Versandort in Österreich und der Bestimmungsort
  außerhalb Österreichs liegt, bei Tieren frühestens ab einem Alter von drei Wochen gegeben. Ab dem 1.1.2025 ist die Transportfähigkeit bei
  Kälbern ab einem Alter von drei Wochen bis zu einem Alter von vier Wochen nur dann gegeben, wenn im abgebenden Tierbestand eine gute
  Kälbergesundheit im Rahmen einer regelmäßigen tierärztlichen Bestandsbetreuung gegeben ist.“
* **§ 20a Abs 5 TTG (Verbot der Direktausfuhr zur Schlachtung oder Mast):** „Transporte von Hausequiden, Hausrindern, Hausschafen, Hausziegen
  und Hausschweinen zum Zwecke der unmittelbaren Schlachtung oder Mast von einem Versandort in Österreich direkt an einen Bestimmungsort in einem
  Drittstaat (außerhalb der Europäischen Union) sind verboten. Ausgenommen von diesem Verbot sind Bestimmungsorte in Staaten mit dem Status
  „EU-Beitrittskandidat“, welche sich bereits im Prozess der Integration von EU-Rechtsvorschriften befinden, oder Staaten der Europäischen
  Freihandelszone (EFTA).“
* **§ 20a Abs 6 TTG (Zuchttiere auf der Straße in Drittstaaten):** „Transporte auf der Straße von Zuchttieren in Drittstatten sind untersagt.
  Ausgenommen davon sind Transporte in Drittstaaten, wenn 1. der Transport so abgeschlossen werden kann, dass nur eine Ruhezeit … erforderlich
  ist, oder 2. diese in Anlage 2 angeführt sind.“ Anlage 2 (`NOR40245966`) nennt: Armenien, Aserbaidschan, Georgien, Kasachstan, Kirgisistan,
  Russische Föderation, Usbekistan.
* **§ 21 Abs 1 TTG (Verwaltungsübertretungen und Geldstrafen):** Die Geldstrafen richten sich nach den Ziffern 1 bis 29: bis 2 000 Euro (Z 8 bis 12,
  14, 16, 24), bis 3 500 Euro (Z 2, 4 bis 6, 13, 15, 18, 19, 22, 23, 25, 27, 28) und 400 bis 5 000 Euro (Z 1, 3, 7, 17, 20, 21, 26, 29). „Im
  Wiederholungsfall kann eine Geldstrafe bis zu 50 Prozent des oben angeführten Strafrahmens erhöht werden.“
* **§ 21 Abs 2 TTG (Tierseuchen):** „… ist bei Vorsatz mit einer Geldstrafe bis zu 4 360 Euro, im Fall der Fahrlässigkeit mit einer Geldstrafe
  bis zu 1 450 Euro zu bestrafen.“
* **§ 21 Abs 5 TTG (vorläufige Sicherheit):** „… ein Betrag bis zu 1 500 Euro, maximal aber 30 vH der für die jeweilige Übertretung gesetzlich
  vorgesehenen Höchststrafe, festgesetzt werden.“

## Lesarten

* **Höchstdauer als Obergrenze (Lesart):** „festgelegt“ und „maximal“ setzen Grenzen. Eine Dauer von genau 4,5 Stunden ist noch zulässig
  (`schlacht_grenze_270`), die Lesart ist hier so gewählt.
* **Verlängerung nur bei Notwendigkeit (Lesart):** Die Verlängerung nach § 18 Abs 1 und Abs 2 ist eine Eingabe (`Wertung`): ob die geographischen,
  strukturellen oder vertraglichen Gründe vorliegen, sagt der Wortlaut nicht von selbst. Die Antwort ist dann `offen`.
* **‚Um bis zu 50 Prozent erhöht‘ (Lesart):** Der Wiederholungsaufschlag ist als Höchstbetrag 1,5-mal des Strafrahmens gelesen. Das Gesetz sagt
  „kann … erhöht werden“: es ist eine Befugnis, keine Pflicht.
* **Welche Tiere § 18 Abs 2 erfasst (offen):** Der Zusatz ‚am Ende ihrer Nutzungsdauer, die für die Schlachtung vorgesehen sind‘ kann nur die
  Legehennen oder die ganze Aufzählung samt Nutz- und Zuchttieren betreffen. Das Modell entscheidet das nicht: `nutztierDauerZulaessig` setzt
  voraus, dass das Tier unter Abs 2 fällt. Die Materialien (ErläutRV 142 BlgNR XXIII. GP) sind nicht gelesen.
* **Gar keine Ruhezeit (Lesart):** § 20a Abs 6 Z 1 nimmt Transporte aus, die so abgeschlossen werden können, „dass nur eine Ruhezeit …
  erforderlich ist“. Das Modell zählt einen Transport ohne jede Ruhezeit dazu (Eingabe `hoechstensEineRuhezeit`); ‚nur eine‘ lässt sich auch
  als ‚genau eine‘ lesen.
* **Geld:** alle Beträge in Cent.
* **Alter in Tagen (Lesart):** „drei Wochen“ sind 21 Tage, „vier Wochen“ 28 Tage; „bis zu einem Alter von vier Wochen“ rechnet die Grenze mit
  (`kaelber_28_eingeschlossen`).

## Rechtsprechung

Abfrage `ris.py judikatur "TTG 2007"` (Norm, nur Rechtssätze; so führt das RIS das Gesetz) am 23. Dezember 2026: VwGH 10 Rechtssätze,
OGH und VfGH je 0. Alle zehn gelesen:

* **VwGH Ra 2024/02/0207, 28. 11. 2024** (zwei Rechtssätze; einer auch zu Ra 2024/02/0208, 22. 11. 2024, dort nur zu Z 3): Die Übertretungen
  nach § 21 Abs 1 Z 3 (nicht transportfähige Tiere) und Z 11 (Nachweise) sind Ungehorsamsdelikte nach § 5 Abs 1 VStG: Der Beschuldigte muss
  glaubhaft machen, dass ihn kein Verschulden trifft. Außerdem: Kann der Lenker die Zulassung bei der Kontrolle nicht vorweisen, durfte sie
  als nicht rechtzeitig nachgewiesen gewertet werden.
* **VwGH Ra 2020/02/0268, 18. 3. 2022** (fünf Rechtssätze): Nach § 21 sind alle am Transport Beteiligten in ihrem Bereich verantwortlich; auch
  der Lenker ist Normadressat (Z 1 und 4). Mehrere Abweichungen des Transportmittels sind eine Übertretung nach Z 4, nicht zwei. Die
  übrigen Sätze betreffen die Bodenfläche für Geflügel und die Verfahrenskosten.
* **VwGH Ra 2025/02/0033, 6. 3. 2025:** Die Transportfähigkeit eines Tieres ist vorrangig eine Tatsachenfrage des Einzelfalls.
* **VwGH Ra 2025/02/0080, 6. 8. 2025:** Die Vollziehung des Tiertransportrechts ist Bundessache.

Verschulden, die verantwortliche Person, Transportfähigkeit und Verfahren sind in diesem Modul nicht modelliert; keiner der zehn Sätze
betrifft die Zahlen der §§ 18, 19, die Ausfuhrregeln des § 20a oder die Höhe der Strafrahmen.

Landesverwaltungsgerichte nach Norm, 23. 12. 2026: zu § 18, § 19 und § 20a keine Treffer, zu § 21 25 Treffer (die ersten zehn angesehen). Sie
betreffen vor allem Pflichten nach der Verordnung (EG) Nr. 1/2005 und die Strafbemessung; von den zehn angesehenen legt keiner eine der hier gewählten Lesarten fest.
Das einzige der 25 Dokumente, dessen Normen die Ziffer 26 nennen, ist LVwG Kärnten KLVwG-732/4/2024, 19. 8. 2024, ECLI:AT:LVWGKA:2024:KLVwG.732.4.2024 (kein
Höchstgericht): Auf einen Transport nach Bulgarien ist die Ziffer nicht anwendbar, weil sie sich nur auf Transporte im Inland bezieht. Zur
Höchstdauer selbst und zu § 19 (Fahrt in einen benachbarten Mitgliedstaat) sagt das Erkenntnis nichts.

## Befunde

* **Höchstdauer ist eine Grenze, und ihre Verlängerung ist eine offene Frage (`schlacht_ueber_verlaengerung_nein`, `schlacht_ohne_notwendigkeit_offen`, `schlacht_ohne_verlaengerung_nein`):**
  Über 4,5 Stunden hinaus ist der Transport ohne die Verlängerung unzulässig; über 8 oder 8,5 Stunden (je nach Lenkerpausen) ist er nach
  § 18 Abs 1 nie zulässig, auch nicht bei notwendiger Verlängerung. Ob § 19 eine andere Grenze setzt, ist Lesart und nicht modelliert.
* **Die Kälberregel gilt erst ab 1. 1. 2025 (`kaelber_regel_gdw`):** Für ein Kalb von 21 bis 28 Tagen ohne gute Kälbergesundheit im Bestand ist die
  Altersbedingung seit 1. 9. 2022 genau dann nicht erfüllt, wenn der Stichtag am oder nach dem 1. 1. 2025 liegt. Am 31. 12. 2024 gilt für ein 25 Tage altes Kalb ohne
  Gesundheitsnachweis noch die Drei-Wochen-Regel (`ja`), am 1. 1. 2025 nicht mehr (`nein`). Vor dem 1. 9. 2022 gab es § 20a nicht
  (`exportAltersbedingung` liefert dafür `offen`). `ja` bei `exportAltersbedingung` heißt nur: die Altersbedingung ist erfüllt,
  nicht, dass der Transport zulässig ist (Zielstaat, Ruhezeit, § 20a Abs 5 bleiben offen).
* **Strafrahmen nach Ziffern, nicht nach Tatbeständen (`strafklasse_vollstaendig`):** Jede Ziffer des § 21 Abs 1 hat genau eine Klasse; eine Ziffer
  außerhalb von 1 bis 29 hat keinen Rahmen (`none`). Für die Ziffern 1, 3, 7, 17, 20, 21, 26 und 29 nennt der Text auch 400 Euro als
  Mindestbetrag (`mindeststrafe`); außerordentliche Milderung nach dem VStG ist nicht modelliert.

## Nicht modelliert

* Vollzug, Überwachung, Kontroll- und Krisenpläne (§§ 3 bis 9), Zulassungen und Befähigungsnachweise (§§ 10 bis 13).
* Besondere Bestimmungen für Transporte nach § 14, tierseuchenrechtliche Mindestanforderungen (§ 15, nur der Strafrahmen nach § 21 Abs 2),
  zusätzliche Pflichten bei Luft- und Schienentransport (§§ 16, 17), das vorübergehende Beförderungsverbot (§ 20).
* § 20a Abs 2 bis 4 und 7 (junge Tiere innerbetrieblich und auf Weiden, Ruhezeit bei Jungtieren, Evaluierung, Änderung der Anlage 2) und die
  Ruhezeit selbst (Anhang I Kapitel V der Verordnung (EG) Nr. 1/2005).
* Die Strafbarkeit im Ausland (§ 21 Abs 3), § 21 Abs 4, die Widmung der Strafgelder (§ 22) und die Datenverarbeitung (§ 22a).
* Die Subsidiarität des § 21 Abs 1 (Tat als gerichtlich strafbare Handlung) und die Strafbemessung im Einzelfall; der Strafrahmen ist der
  Rahmen, nicht die Strafe.
-/

-- Modultabelle: §§ 18, 19, 20a, 21 TTG 2007, Anlage 2 | `schlacht_ueber_verlaengerung_nein`, `kaelber_regel_gdw`, `strafklasse_vollstaendig`

namespace AustrianLawLean.TTG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Höchstdauer (§ 18, § 19) — Zeiten in Minuten -/

/-- § 18 Abs 1 Satz 1: 4,5 Stunden für Schlachttiere im Inland, in Minuten. -/
def schlachtDauerBasis : Nat := 270

/-- § 18 Abs 1 Satz 2: Verlängerung auf 8 Stunden, bei Lenkerpausen auf 8,5 Stunden (Minuten). -/
def schlachtDauerVerlaengert (lenkerpausen : Bool) : Nat :=
  if lenkerpausen then 510 else 480

/-- § 18 Abs 1: Beförderungsdauer für Schlachttiere im Inland. Innerhalb der Basis ist sie `ja`. Darüber ist sie nur mit der
    Notwendigkeit der Verlängerung (`notwendig`, eine Wertung: geographische, strukturelle Gründe oder Verträge) bis zur verlängerten
    Dauer zulässig. Lesart: die Grenzen sind Obergrenzen (siehe Kopf). -/
def schlachtZulaessig (dauer : Nat) (lenkerpausen : Bool) (notwendig : Wertung) : Wertung :=
  if dauer ≤ schlachtDauerBasis then .ja
  else if dauer ≤ schlachtDauerVerlaengert lenkerpausen then notwendig
  else .nein

/-- § 18 Abs 2: „für Nutz- und Zuchttiere sowie Legehennen am Ende ihrer Nutzungsdauer, die für die Schlachtung vorgesehen sind“: 8 Stunden
    (480 Minuten), im Einzelfall bis 10 Stunden (600 Minuten), wenn die geographischen Gegebenheiten es unumgänglich machen (Wertung). Ob das
    Tier unter Abs 2 fällt, setzt die Funktion voraus (siehe Kopf, Lesarten). -/
def nutztierDauerZulaessig (dauer : Nat) (unumgaenglich : Wertung) : Wertung :=
  if dauer ≤ 480 then .ja
  else if dauer ≤ 600 then unumgaenglich
  else .nein

/-- § 19: Straßentransportmittel mit Erleichterungen nach Art 18 Abs 4 der Verordnung (EG) Nr. 1/2005 dürfen bei Beförderungen über acht
    Stunden verwendet werden, wenn der letzte Bestimmungsort in höchstens zehn Stunden erreichbar ist und die Beförderung im Inland oder
    aus dem Inland in einen benachbarten EU-Mitgliedstaat geht. Alle drei Umstände sind Tatsachen (Pflichtfelder). -/
def achtStundenAusnahme (erleichterungErlaubt inlandOderNachbar letzterOrtInZehn : Bool) : Bool :=
  erleichterungErlaubt && inlandOderNachbar && letzterOrtInZehn

/-! ## Transportfähigkeit für die Ausfuhr (§ 20a Abs 1) -/

/-- Inkrafttreten des Gesetzes (§ 24 Abs 1): 1. 8. 2007. -/
def inKraft2007 : Datum := ⟨2007, 8, 1⟩

/-- Beginn der Fassung 2022 (§ 24 Abs 10): ab hier gilt § 20a in der modellierten Form. -/
def fassung2022 : Datum := ⟨2022, 9, 1⟩

/-- Beginn der Kälberregel (§ 20a Abs 1 Satz 2): 1. 1. 2025. -/
def kaelberRegel : Datum := ⟨2025, 1, 1⟩

/-- Nur die Altersbedingung des § 20a Abs 1 für die Ausfuhr (Versandort Österreich, Bestimmungsort außerhalb Österreichs): ab drei Wochen
    (21 Tage) frühestens. Für Kälber bis zu vier Wochen (28 Tage, eingeschlossen, Lesart) gilt ab 1. 1. 2025 zusätzlich: „wenn im abgebenden
    Tierbestand eine gute Kälbergesundheit im Rahmen einer regelmäßigen tierärztlichen Bestandsbetreuung gegeben ist“ (Wertung). `ja` heißt: Altersbedingung erfüllt, nicht: Transport zulässig. Zielstaat, Ruhezeit und § 20a Abs 5
    entscheidet diese Funktion nicht. Vor dem 1. 9. 2022 nicht modelliert: `offen`. -/
def exportAltersbedingung (stichtag : Datum) (alterTage : Nat) (istKalb : Bool) (gesundheitGut : Wertung) : Wertung :=
  if Datum.lt stichtag fassung2022 then .offen
  else if alterTage < 21 then .nein
  else if istKalb && Datum.le kaelberRegel stichtag && alterTage ≤ 28 then
    gesundheitGut
  else .ja

/-- § 18 Abs 1 am Stichtag: die Zahlen gelten seit dem 1. 8. 2007 (§ 24 Abs 1); davor galt anderes Recht (`offen`). -/
def schlachtZulaessigAm (stichtag : Datum) (dauer : Nat) (lenkerpausen : Bool) (notwendig : Wertung) : Wertung :=
  if Datum.lt stichtag inKraft2007 then .offen else schlachtZulaessig dauer lenkerpausen notwendig

/-- § 18 Abs 2 am Stichtag, wie `schlachtZulaessigAm`. -/
def nutztierDauerZulaessigAm (stichtag : Datum) (dauer : Nat) (unumgaenglich : Wertung) : Wertung :=
  if Datum.lt stichtag inKraft2007 then .offen else nutztierDauerZulaessig dauer unumgaenglich

/-! ## Verbote für Direktausfuhr und Zuchttiere (§ 20a Abs 5 und 6) -/

/-- § 20a Abs 5: Hausequiden, Hausrinder, Hausschafe, Hausziegen und Hausschweine zur unmittelbaren Schlachtung oder Mast, direkt aus
    Österreich in einen Drittstaat, verboten. Ausnahme: EU-Beitrittskandidaten im Integrationsprozess oder EFTA-Staaten. `nein` heißt nur:
    nicht nach Abs 5 verboten. Vor dem 1. 9. 2022 gab es § 20a nicht: `offen`. -/
def direktausfuhrVerbotAbs5 (stichtag : Datum) (hausTier zweckSchlachtOderMast direkt inDrittstaat ausnahmestaat : Bool) : Wertung :=
  if Datum.lt stichtag fassung2022 then .offen
  else if hausTier && zweckSchlachtOderMast && direkt && inDrittstaat && !ausnahmestaat then .ja
  else .nein

/-- Zielstaat eines Zuchttiertransports: die sieben Staaten der Anlage 2 zu § 20a Abs 6 und jeder andere Drittstaat. -/
inductive Zielstaat where
  | armenien
  | aserbaidschan
  | georgien
  | kasachstan
  | kirgisistan
  | russischeFoederation
  | usbekistan
  | anderer
  deriving DecidableEq, Repr

/-- Der Name, unter dem Anlage 2 den Staat anführt; `none` für jeden anderen Drittstaat. -/
def Zielstaat.anlage2Name : Zielstaat → Option String
  | .armenien => some "Armenien"
  | .aserbaidschan => some "Aserbaidschan"
  | .georgien => some "Georgien"
  | .kasachstan => some "Kasachstan"
  | .kirgisistan => some "Kirgisistan"
  | .russischeFoederation => some "Russische Föderation"
  | .usbekistan => some "Usbekistan"
  | .anderer => none

/-- Anlage 2 zu § 20a Abs 6: Drittstaaten, in die Zuchttiere auf der Straße transportiert werden dürfen. Die Liste ist Regelungsgehalt
    (Ausnahme vom Verbot), nicht Katalog; die Namen kommen aus `Zielstaat`. -/
def anlage2 : List String :=
  [Zielstaat.armenien, .aserbaidschan, .georgien, .kasachstan, .kirgisistan, .russischeFoederation, .usbekistan].filterMap
    Zielstaat.anlage2Name

/-- § 20a Abs 6: Straßentransport von Zuchttieren in einen Drittstaat ist untersagt, außer er braucht höchstens eine Ruhezeit (Tatsache;
    auch ohne jede Ruhezeit, Lesart) oder der Drittstaat steht in Anlage 2 (`Zielstaat`). Ergebnis: `ja` = verboten, `nein` = ausgenommen, `offen` = Abs 6 greift nicht (Straße, Zuchttier und
    Drittstaat müssen feststehen; ob dann etwas anderes gilt, sagt das Modell nicht). Vor dem 1. 9. 2022 gab es § 20a nicht: `offen`. -/
def zuchttierVerbotAbs6 (stichtag : Datum) (strasse zuchttier inDrittstaat hoechstensEineRuhezeit : Bool) (staat : Zielstaat) : Wertung :=
  if Datum.lt stichtag fassung2022 || !(strasse && zuchttier && inDrittstaat) then .offen
  else if hoechstensEineRuhezeit || staat.anlage2Name.isSome then .nein
  else .ja

/-! ## Strafrahmen (§ 21) -/

/-- Strafklassen des § 21 Abs 1: bis 2 000 Euro, bis 3 500 Euro, 400 bis 5 000 Euro. -/
inductive Strafklasse where
  | bis2000
  | bis3500
  | von400bis5000
  deriving DecidableEq, Repr

/-- Die Strafklasse der Ziffer `z` des § 21 Abs 1 (Ziffern 1 bis 29). Außerhalb dieser Ziffern: `none`. -/
def strafklasse (z : Nat) : Option Strafklasse :=
  if z ∈ [8, 9, 10, 11, 12, 14, 16, 24] then some .bis2000
  else if z ∈ [2, 4, 5, 6, 13, 15, 18, 19, 22, 23, 25, 27, 28] then some .bis3500
  else if z ∈ [1, 3, 7, 17, 20, 21, 26, 29] then some .von400bis5000
  else none

/-- Höchstbetrag einer Strafklasse in Cent (ohne Wiederholungsfall), § 21 Abs 1 in der geltenden Fassung. Ohne Stichtag; für den Stichtag
    der Tat siehe `strafklasseAm`. -/
def hoechststrafe : Strafklasse → Nat
  | .bis2000 => 200000
  | .bis3500 => 350000
  | .von400bis5000 => 500000

/-- Mindestbetrag einer Strafklasse in Cent: nur „von 400 Euro bis zu 5 000 Euro“ nennt einen; sonst keiner (`none`). -/
def mindeststrafe : Strafklasse → Option Nat
  | .von400bis5000 => some 40000
  | _ => none

/-- Strafklasse der Ziffer `z` am Stichtag der Tat: vor dem 1. 9. 2022 galt eine andere Zuordnung, nicht modelliert (`none`). -/
def strafklasseAm (stichtag : Datum) (z : Nat) : Option Strafklasse :=
  if Datum.lt stichtag fassung2022 then none else strafklasse z

/-- Mindestbetrag am Stichtag der Tat: vor dem 1. 9. 2022 nicht modelliert (`none`, die frühere Fassung nannte keinen). -/
def mindeststrafeAm (stichtag : Datum) (k : Strafklasse) : Option Nat :=
  if Datum.lt stichtag fassung2022 then none else mindeststrafe k

/-- Höchstbetrag bei Wiederholung: bis zu 50 Prozent mehr (Lesart: Obergrenze das 1,5-Fache). -/
def hoechststrafeWiederholt (k : Strafklasse) : Nat :=
  hoechststrafe k * 3 / 2

/-- § 21 Abs 2: Tierseuchen-Übertretung, Höchstbetrag in Cent bei Vorsatz (4 360 Euro) und Fahrlässigkeit (1 450 Euro). -/
def tierseuchenHoechst (vorsatz : Bool) : Nat :=
  if vorsatz then 436000 else 145000

/-- § 21 Abs 5: vorläufige Sicherheit in Cent, höchstens 1 500 Euro und höchstens 30 vH der Höchststrafe (in Cent). -/
def vorlaeufigeSicherheitMax (hoechst : Nat) : Nat :=
  min 150000 (hoechst * 30 / 100)

/-! ## Beispiele -/

example : schlachtZulaessig 270 false .offen = .ja := by decide
example : schlachtZulaessig 300 false .ja = .ja := by decide
example : schlachtZulaessig 481 true .ja = .ja := by decide
example : schlachtZulaessig 480 false .offen = .offen := by decide
example : schlachtZulaessig 480 false .nein = .nein := by decide
example : schlachtZulaessig 511 true .ja = .nein := by decide
example : schlachtZulaessig 271 false .offen = .offen := by decide
example : schlachtZulaessig 481 false .ja = .nein := by decide
example : schlachtZulaessig 510 true .ja = .ja := by decide
example : nutztierDauerZulaessig 481 .offen = .offen := by decide
example : nutztierDauerZulaessig 600 .ja = .ja := by decide
example : nutztierDauerZulaessig 601 .ja = .nein := by decide
example : achtStundenAusnahme true true true = true := by decide
example : achtStundenAusnahme true true false = false := by decide
example : exportAltersbedingung ⟨2021, 6, 1⟩ 21 false .nein = .offen := by decide
example : exportAltersbedingung ⟨2022, 8, 31⟩ 25 false .nein = .offen := by decide
example : exportAltersbedingung ⟨2022, 9, 1⟩ 25 false .nein = .ja := by decide
example : exportAltersbedingung ⟨2026, 6, 1⟩ 21 false .nein = .ja := by decide
example : exportAltersbedingung ⟨2026, 6, 1⟩ 20 false .nein = .nein := by decide
example : exportAltersbedingung ⟨2025, 1, 1⟩ 25 true .nein = .nein := by decide
example : exportAltersbedingung ⟨2026, 6, 1⟩ 20 false .ja = .nein := by decide
example : exportAltersbedingung ⟨2026, 6, 1⟩ 21 true .nein = .nein := by decide
example : exportAltersbedingung ⟨2026, 6, 1⟩ 21 true .ja = .ja := by decide
example : exportAltersbedingung ⟨2026, 6, 1⟩ 29 true .nein = .ja := by decide
example : exportAltersbedingung ⟨2024, 6, 1⟩ 21 true .nein = .ja := by decide
example : direktausfuhrVerbotAbs5 ⟨2026, 6, 1⟩ true true true true false = .ja := by decide
example : direktausfuhrVerbotAbs5 ⟨2026, 6, 1⟩ true true true true true = .nein := by decide
example : direktausfuhrVerbotAbs5 ⟨2026, 6, 1⟩ true true true false false = .nein := by decide
example : direktausfuhrVerbotAbs5 ⟨2022, 9, 1⟩ true true true true false = .ja := by decide
example : direktausfuhrVerbotAbs5 ⟨2022, 8, 31⟩ true true true true false = .offen := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .georgien = .nein := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .anderer = .ja := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true true .anderer = .nein := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true false false .anderer = .offen := by decide
example : zuchttierVerbotAbs6 ⟨2022, 8, 31⟩ true true true false .anderer = .offen := by decide
example : zuchttierVerbotAbs6 ⟨2022, 9, 1⟩ true true true false .anderer = .ja := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ false true true false .anderer = .offen := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true false true false .anderer = .offen := by decide
example : direktausfuhrVerbotAbs5 ⟨2026, 6, 1⟩ false true true true false = .nein := by decide
example : direktausfuhrVerbotAbs5 ⟨2026, 6, 1⟩ true false true true false = .nein := by decide
example : direktausfuhrVerbotAbs5 ⟨2026, 6, 1⟩ true true false true false = .nein := by decide
example : achtStundenAusnahme false true true = false := by decide
example : achtStundenAusnahme true false true = false := by decide
example : exportAltersbedingung ⟨2026, 6, 1⟩ 25 true .offen = .offen := by decide
example : strafklasse 0 = none := by decide
example : strafklasse 30 = none := by decide
example : strafklasse 26 = some .von400bis5000 := by decide
example : strafklasse 39 = none := by decide
example : hoechststrafeWiederholt .bis3500 = 525000 := by decide
example : strafklasseAm ⟨2022, 8, 31⟩ 29 = none := by decide
example : strafklasseAm ⟨2022, 9, 1⟩ 29 = some .von400bis5000 := by decide
example : mindeststrafeAm ⟨2022, 8, 31⟩ .von400bis5000 = none := by decide
example : mindeststrafeAm ⟨2026, 6, 1⟩ .von400bis5000 = some 40000 := by decide
example : mindeststrafe .bis3500 = none := by decide
example : schlachtZulaessigAm ⟨2026, 6, 1⟩ 270 false .offen = .ja := by decide
example : schlachtZulaessigAm ⟨2007, 7, 31⟩ 270 false .ja = .offen := by decide
example : schlachtZulaessigAm ⟨2007, 8, 1⟩ 270 false .ja = .ja := by decide
example : nutztierDauerZulaessigAm ⟨2007, 7, 31⟩ 480 .nein = .offen := by decide
example : nutztierDauerZulaessigAm ⟨2007, 8, 1⟩ 480 .nein = .ja := by decide
example : tierseuchenHoechst true = 436000 := by decide
example : tierseuchenHoechst false = 145000 := by decide
example : vorlaeufigeSicherheitMax 500000 = 150000 := by decide
example : vorlaeufigeSicherheitMax 200000 = 60000 := by decide
example : vorlaeufigeSicherheitMax 525000 = 150000 := by decide
example : hoechststrafe .bis2000 = 200000 ∧ hoechststrafe .von400bis5000 = 500000 := by decide
example : mindeststrafeAm ⟨2022, 9, 1⟩ .von400bis5000 = some 40000 := by decide
example : schlachtZulaessigAm ⟨2026, 6, 1⟩ 300 false .ja = .ja ∧ schlachtZulaessigAm ⟨2026, 6, 1⟩ 300 false .nein = .nein := by decide
example : schlachtZulaessigAm ⟨2026, 6, 1⟩ 490 true .ja = .ja ∧ schlachtZulaessigAm ⟨2026, 6, 1⟩ 490 false .ja = .nein := by decide
example : anlage2 = ["Armenien", "Aserbaidschan", "Georgien", "Kasachstan", "Kirgisistan", "Russische Föderation", "Usbekistan"] := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .russischeFoederation = .nein := by decide
example : zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .armenien = .nein ∧
    zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .aserbaidschan = .nein ∧
    zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .kasachstan = .nein ∧
    zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .kirgisistan = .nein ∧
    zuchttierVerbotAbs6 ⟨2026, 6, 1⟩ true true true false .usbekistan = .nein := by decide

/-! ## Sätze -/

/-- Die Grenze von 4,5 Stunden gehört noch zur Zulässigkeit (Lesart). Ausgewiesen: entfaltet die Definition. -/
theorem schlacht_grenze_270 (n : Wertung) (l : Bool) : schlachtZulaessig schlachtDauerBasis l n = .ja := by
  simp [schlachtZulaessig, schlachtDauerBasis]

/-- Über die verlängerte Dauer des § 18 Abs 1 (480 Minuten, mit Lenkerpausen 510) hinaus ist ein Schlachttiertransport nicht zulässig, auch
    nicht bei notwendiger Verlängerung. Gilt nur für § 18; ob § 19 diese Grenze verlängert, ist hier nicht modelliert. -/
theorem schlacht_ueber_verlaengerung_nein (d : Nat) (l : Bool) (n : Wertung) (h : schlachtDauerVerlaengert l < d) :
    schlachtZulaessig d l n = .nein := by
  have h1 : ¬ d ≤ schlachtDauerBasis := by
    unfold schlachtDauerVerlaengert at h; unfold schlachtDauerBasis; split at h <;> omega
  have h2 : ¬ d ≤ schlachtDauerVerlaengert l := by omega
  unfold schlachtZulaessig
  simp [h1, h2]

/-- Steht fest, dass die Verlängerung nicht notwendig ist, ist jede Dauer über 4,5 Stunden unzulässig. -/
theorem schlacht_ohne_verlaengerung_nein (d : Nat) (l : Bool) (h : 270 < d) : schlachtZulaessig d l .nein = .nein := by
  have h1 : ¬ d ≤ schlachtDauerBasis := by unfold schlachtDauerBasis; omega
  simp [schlachtZulaessig, h1]

/-- Ohne feststehende Notwendigkeit bleibt eine Dauer über 4,5 Stunden offen, bis zur verlängerten Grenze. -/
theorem schlacht_ohne_notwendigkeit_offen (d : Nat) (l : Bool) (h1 : 270 < d) (h2 : d ≤ schlachtDauerVerlaengert l) :
    schlachtZulaessig d l .offen = .offen := by
  have h3 : ¬ d ≤ schlachtDauerBasis := by unfold schlachtDauerBasis; omega
  unfold schlachtZulaessig
  simp [h3, h2]

/-- Die Lenkerpausen verlängern die Grenze von 8 auf 8,5 Stunden. Ausgewiesen: entfaltet die Definition. -/
theorem lenkerpausen_verlaengert : schlachtDauerVerlaengert true = 510 ∧ schlachtDauerVerlaengert false = 480 := by
  simp [schlachtDauerVerlaengert]

/-- Beginn der Kälberregel an beiden Tagen: am 31. 12. 2024 erfüllt ein 25 Tage altes Kalb die Altersbedingung auch ohne gute
    Kälbergesundheit, am 1. 1. 2025 nicht. Ausgewiesen: zwei ausgewertete Beispiele. -/
theorem kaelber_regel_nur_ab_2025 :
    exportAltersbedingung ⟨2024, 12, 31⟩ 25 true .nein = .ja ∧ exportAltersbedingung ⟨2025, 1, 1⟩ 25 true .nein = .nein := by
  decide

/-- Ab der Fassung 2022 scheitert ein Kalb von 21 bis 28 Tagen ohne gute Kälbergesundheit genau dann an der Altersbedingung, wenn der
    Stichtag am oder nach dem 1. 1. 2025 liegt (§ 20a Abs 1 Satz 2). -/
theorem kaelber_regel_gdw (t : Datum) (a : Nat) (ht : Datum.lt t fassung2022 = false) (h1 : 21 ≤ a) (h2 : a ≤ 28) :
    exportAltersbedingung t a true .nein = .nein ↔ Datum.le kaelberRegel t = true := by
  have h3 : ¬ a < 21 := by omega
  cases h : Datum.le kaelberRegel t <;> simp [exportAltersbedingung, ht, h3, h2, h]

example : exportAltersbedingung ⟨2025, 1, 1⟩ 28 true .nein = .nein :=
  (kaelber_regel_gdw ⟨2025, 1, 1⟩ 28 (by decide) (by decide) (by decide)).2 (by decide)

/-- Ein Kalb von 28 Tagen (vier Wochen) fällt unter die Kälberregel: es braucht die Gesundheit (Lesart, Grenze eingeschlossen). Ausgewiesen: zwei ausgewertete Beispiele. -/
theorem kaelber_28_eingeschlossen :
    exportAltersbedingung ⟨2026, 6, 1⟩ 28 true .nein = .nein ∧ exportAltersbedingung ⟨2026, 6, 1⟩ 29 true .nein = .ja := by
  decide

/-- Die Wiederholung erhöht den Höchstbetrag in diesem Modell höchstens um die Hälfte (Lesart, ausgewiesen: folgt aus der Definition). -/
theorem wiederholung_hoechstens_anderthalb (k : Strafklasse) :
    hoechststrafeWiederholt k * 2 ≤ hoechststrafe k * 3 := by
  unfold hoechststrafeWiederholt
  cases k <;> decide

/-- Genau die Ziffern 1 bis 29 des § 21 Abs 1 haben einen Strafrahmen. -/
theorem strafklasse_vollstaendig (z : Nat) : (strafklasse z).isSome = true ↔ 1 ≤ z ∧ z ≤ 29 := by
  by_cases h : z < 30
  · have k : ∀ z < 30, ((strafklasse z).isSome = true ↔ 1 ≤ z ∧ z ≤ 29) := by decide
    exact k z h
  · have h8 : z ∉ [8, 9, 10, 11, 12, 14, 16, 24] := by simp; omega
    have h35 : z ∉ [2, 4, 5, 6, 13, 15, 18, 19, 22, 23, 25, 27, 28] := by simp; omega
    have h45 : z ∉ [1, 3, 7, 17, 20, 21, 26, 29] := by simp; omega
    simp only [strafklasse, ite_eq_right h8, ite_eq_right h35, ite_eq_right h45]
    simp
    omega

/-- Die Zuordnung der Ziffern zu den drei Strafklassen, wie in § 21 Abs 1 aufgezählt. -/
theorem strafklasse_zuordnung :
    (List.range' 1 29).filter (fun z => strafklasse z = some .bis2000) = [8, 9, 10, 11, 12, 14, 16, 24] ∧
    (List.range' 1 29).filter (fun z => strafklasse z = some .bis3500) = [2, 4, 5, 6, 13, 15, 18, 19, 22, 23, 25, 27, 28] ∧
    (List.range' 1 29).filter (fun z => strafklasse z = some .von400bis5000) = [1, 3, 7, 17, 20, 21, 26, 29] := by
  decide

end AustrianLawLean.TTG

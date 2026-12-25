import AustrianLawLean.VerG.Statuten
import AustrianLawLean.VersG.Anzeige
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VersG.Begriff
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Vereinsbeschlüsse, Vereinsversammlungen, Ausschluss (§§ 7, 10 VerG 2002)

Schließt an `VerG/Statuten.lean` (Schlichtung, Rechtsweg, § 8) und an `VersG/Anzeige.lean` (Anzeigepflicht) an.
Hier: wann ein Vereinsbeschluss nichtig oder bloß anfechtbar ist (mit der Jahresfrist tagesgenau), wie die
Versammlung eines Vereins nach dem VersG einzuordnen ist (§ 10) und wann ein Mitglied ausgeschlossen werden darf.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. VerG 2002 (Gesetzesnummer 20001917): § 7 (`NOR40029818`), § 10
(`NOR40029821`). ABGB (Gesetzesnummer 10001622): § 902 (`NOR12018626`), § 903 (`NOR12018627`), § 1210
(`NOR40165256`).

Zitate:
* **§ 7 VerG:** „Beschlüsse von Vereinsorganen sind nichtig, wenn dies Inhalt und Zweck eines verletzten Gesetzes
  oder die guten Sitten gebieten. Andere gesetz- oder statutenwidrige Beschlüsse bleiben gültig, sofern sie nicht
  binnen eines Jahres ab Beschlussfassung gerichtlich angefochten werden. Jedes von einem Vereinsbeschluss
  betroffene Vereinsmitglied ist zur Anfechtung berechtigt.“
* **§ 10 VerG:** „Für Versammlungen, die von einem Verein abgehalten werden, gilt das Versammlungsgesetz 1953,
  BGBl. Nr. 98/1953, mit der Maßgabe, dass die Mitglieder des Vereins als geladene Gäste gemäß § 2 Abs. 1 dieses
  Gesetzes anzusehen sind.“
* **§ 902 Abs 2 ABGB:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen
  Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses
  entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten
  Tag dieses Monats.“
* **§ 903 ABGB:** „Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines Versäumnisses treten erst
  mit dem Ablauf des letzten Tages der Frist ein. Fällt der für die Abgabe einer Erklärung oder für eine
  Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle,
  vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“
* **§ 1210 ABGB:** „(1) Aufgrund der Klage eines Gesellschafters kann die Auflösung der Gesellschaft vor dem
  Ablauf der für ihre Dauer bestimmten Zeit oder bei einer für unbestimmte Zeit eingegangenen Gesellschaft ohne
  Kündigung durch gerichtliche Entscheidung ausgesprochen werden, wenn ein wichtiger Grund vorliegt.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen (OGH, Rechtssätze).

* **Nichtig und anfechtbar.** OGH RS0121262 (Rechtssatz `JJR_20060912_OGH0002_0010OB00137_06P0000_001`): »§ 7 VerG 2002
  normiert, dass gesetz- oder auch statutenwidrige Beschlüsse eines Vereins bis zu ihrer erfolgreichen Anfechtung
  wirksam sind, es sei denn, Inhalt und Zweck des verletzten Gesetzes oder die guten Sitten erforderten die
  absolute Nichtigkeit des Beschlusses. § 7 VerG 2002 differenziert demgemäß zwischen anfechtbaren Beschlüssen, die
  vorerst gültig sind und erst mit Rechtskraft des über die Anfechtungsklage befindenden Gerichtsurteils vernichtet
  werden, und von Anfang nicht gültig zustandegekommenen und daher rechtsunwirksamen („nichtigen“) Beschlüssen.«
  Ebenso RS0123632: Ein Beschluss kann »auch wegen der Art seines Zustandekommens gegen die guten Sitten
  verstoßen und deshalb nichtig sein«. RS0134422: Die Wahl des Vorstands ist ein Beschluss nach § 7.
* **Rechtsschutzinteresse.** RS0039040 (Rechtssatz `JJR_19660222_OGH0002_0040OB00008_6600000_001`): »Die allfällige
  Verletzung von Satzungsbestimmungen kann für sich allein kein Rechtsschutzinteresse begründen und berechtigt das
  Vereinsmitglied nicht zur Klage, wenn durch diese Statutenverletzung nicht ein bestimmtes, aus dem
  Vereinsverhältnis entspringendes Recht beeinträchtigt wird.«
* **Ausschluss.** RS0080399 (Rechtssatz `JJR_19951017_OGH0002_0010OB00045_9400000_001`): »Ein Vereinsausschluss stellt
  die weitestgehende Vertragsstrafe dar und darf nur aus wichtigen Gründen erfolgen. Es ist auch eine restriktive
  Auslegung der wichtigen Gründe geboten, wenn es sich um einen Verein handelt, der rechtlich oder faktisch
  Monopolcharakter hat.« RS0022285 (Rechtssatz `JJR_19590415_OGH0002_0060OB00106_5900000_001`): »Ist in den
  Vereinsstatuten der Ausschluss eines Mitgliedes zwar vorgesehen, sind aber die Ausschließungsgründe nicht
  angeführt, steht der Ausschluss nicht etwa im Belieben von Vereinsorganen, sondern ist nach § 1210 ABGB zu
  beurteilen. Er darf weder mit weit zurückliegenden noch mit erst nachher eingetretenen Tatsachen gerechtfertigt
  werden.« RS0080402 (Rechtssatz `JJR_19951017_OGH0002_0010OB00045_9400000_004`): »Bei jedem Vereinsausschluss ist
  vor allem auch zu beachten, welchen Zweck der Verein verfolgt und aus welchen Mitgliedern er sich
  zusammensetzt.«
* **Rechtsweg.** RS0038953 (Rechtssatz `JJR_19500720_OGH0002_0020OB00472_5000000_002`): »Die subjektiven, aus dem
  Vereinsverhältnis entspringenden Rechte des einzelnen Vereinsmitgliedes können im ordentlichen Rechtsweg geltend
  gemacht werden, so zum Beispiel die Feststellung der Mitgliedschaft bei einem Verein, die Bestreitung der
  Zugehörigkeit, die Unwirksamkeit der Ausschließung aus dem Verein und die Nichtigerklärung eines von der
  Generalversammlung gefassten Beschlusses auf Satzungsänderung.« Zum Schlichtungsvorrang siehe
  `Statuten.rechtswegOffen` (§ 8 VerG, RS0122426).
* **Anfechtungsfrist.** Zur Berechnung der Jahresfrist des § 7 Satz 2 wurde keine Entscheidung gefunden (RIS-
  Abfragen am 11. 12. 2026: Normabfrage „VerG 2002 §7“ mit den Suchworten „Jahresfrist“, „Anfechtung“, „Verfall“:
  0 Treffer). Das Modell rechnet nach § 902 Abs 2 ABGB.
* **Fristende am freien Tag.** OGH RS0017550 (`ECLI:AT:OGH0002:1965:RS0017550`): »Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58 = JBl 1959,101 = VersR 1960,115)«.
  Abfragen am 24. Dezember 2026: ‚VerG §7‘ (22 Rechtssätze) und Entscheidungstexte ‚Vereinsbeschluss UND Anfechtungsfrist
  UND § 903 ABGB‘ (0 Treffer): keine Entscheidung zum Ende der Jahresfrist an einem freien Tag.

## Befunde

* **Nichtig oder anfechtbar (`wirkung_*`):** Ein Beschluss ohne Verstoß ist wirksam; mit Verstoß und geboterter
  Nichtigkeit nichtig, **unabhängig von jeder Frist** (`nichtig_ohne_frist`); mit Verstoß ohne gebotene Nichtigkeit
  wirksam und anfechtbar bis zum Fristende, danach endgültig wirksam. Ist eine der beiden Wertungen offen, bleibt
  die Wirkung offen (`wirkung_offen`).
* **Jahresfrist tagesgenau (`anfechtungsfrist_*`):** Das Ende fällt auf den Tag des folgenden Jahres, der dem
  Beschlusstag entspricht; am letzten Tag ist die Klage noch rechtzeitig, am Tag danach nicht mehr;
  liegt der Jahrestag auf einem freien Tag, rückt das Ende auf den nächsten Werktag (`anfechtungsfrist_wochenende`). Beschluss am
  29. 2. 2028: Fristende 28. 2. 2029 (§ 902 Abs 2 ABGB, „den letzten Tag dieses Monats“).
* **Anfechtungsberechtigung (`anfechtungsberechtigt_*`):** Jedes vom Beschluss betroffene Mitglied; ein
  Nichtmitglied oder ein Mitglied, das vom Beschluss nicht betroffen ist, nicht.
* **Vereinsversammlung (`vereinsversammlung_*`):** Eine Versammlung nur für Mitglieder gilt als Versammlung mit
  geladenen Gästen und ist nicht anzeigepflichtig; steht sie Nichtmitgliedern offen, ist sie allgemein zugänglich
  und anzeigepflichtig (Brücke zu `Anzeige.pflicht`).
* **Ausschluss (`ausschluss_*`):** Ohne wichtigen Grund ist der Ausschluss unwirksam; mit wichtigem Grund nur, wenn
  (bei nicht angeführten Gründen) die Tatsachen weder weit zurückliegen noch erst nachher eingetreten sind und das
  zuständige Organ beschlossen hat; sonst offen. Ein offenes Ergebnis ist weder „rechtmäßig“ noch „unwirksam“
  (`ausschluss_offen_ist_nicht_rechtmaessig`). Der Rechtsweg steht nach § 8 VerG offen, wenn das Schlichtungsverfahren
  beendet ist oder sechs Monate seit der Anrufung vergangen sind (`rechtsweg_ausschluss`).

**Annahmen:** (1) Fristbeginn ist der Tag der Beschlussfassung; die Klage ist rechtzeitig, wenn sie spätestens am
Fristende bei Gericht einlangt (strenge Lesart; Postlauf nicht berücksichtigt). (2) Fällt das Fristende auf einen
Samstag, Sonntag oder Feiertag, genügt die Klage am nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb,
`Grundlagen.Fristende`, `Regel.zivilrecht`). Das ist eine Anwendung: Nach OGH 7 Ob 157/07z und 1 Ob 55/13i gilt § 903 Satz 3 mit
Art 5 für alle materiellrechtlichen Fristen des Privatrechts (ebenso RS0017550 für Verjährungsfristen; das ältere
RS0017546: »§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.«
ist nach unserer Lesart durch die neuere Rechtsprechung überholt, eine ausdrückliche Abkehr wurde nicht gefunden); vorausgesetzt ist, dass nichts Abweichendes vereinbart ist
(ob die Statuten abweichen könnten, ist nicht geprüft); eine Entscheidung zur Klage nach § 7 VerG wurde nicht gefunden. Am Karfreitag bleibt das Ende offen
(Issue #832). (3) „wichtiger Grund“, „weit
zurückliegend“, „erst nachher eingetreten“, die Zuständigkeit des Organs und die gebotene Nichtigkeit sind
Wertungen (Eingabe); Monopolcharakter des Vereins und Vereinszweck (RS0080399, RS0080402) gehen in die Wertung des
wichtigen Grundes ein und verändern das Modell sonst nicht. (4) Ist ein Ausschluss im Statut nicht vorgesehen,
liefert das Modell `offen`: Dazu wurde keine Entscheidung gelesen. (5) Ob die Jahresfrist des § 7 auch für die
Anfechtung eines Ausschlussbeschlusses gilt, wurde nicht entschieden (RS0038953 spricht von der „Unwirksamkeit
der Ausschließung“ im ordentlichen Rechtsweg, ohne eine Frist zu nennen).

## Nicht modelliert

* Das Verfahren der Anfechtungsklage und ihre Wirkung (Rechtskraft des Urteils, Vernichtung des Beschlusses).
* Der Ausschluss als Ausnahme für Organmitglieder (RS0134378: der Vorstand kann ein Organmitglied nicht ausschließen,
  solange die Mitgliederversammlung es nicht abberufen hat; nur dort gelesen, nicht modelliert), Ausschlussgründe
  einzelner Vereinsarten (Berufsverbände, politische Parteien).
* Die Versammlung eines Vereins im Einzelnen (Anzeige, Untersagung): `VersG/Anzeige.lean`, `VersG/Untersagung.lean`.
* Die Hemmung im Frühjahr 2020 rechnet `anfechtungsfristEnde` nach § 2 1. COVID-19-JuBG (die Zeit vom 22. März bis 30. April 2020 wird nicht eingerechnet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 10 VerG 2002, § 1210 ABGB: nichtige und anfechtbare Vereinsbeschlüsse (Jahresfrist tagesgenau), Vereinsversammlung nach dem VersG, Ausschluss eines Mitglieds (OGH) | `nichtig_ohne_frist`, `anfechtungsfrist_grenze`, `anfechtungsfrist_schalttag`, `rechtsschutzinteresse_ohne_recht`, `vereinsversammlung_nur_mitglieder_nie_anzeigepflichtig`, `ausschluss_ohne_wichtigen_grund`, `ausschluss_offen_ist_nicht_rechtmaessig`, `rechtsweg_ausschluss`

namespace AustrianLawLean.VerG.Mitgliedschaft

open Grundlagen.Wertung AVG.Fristen
open Grundlagen.Fristende (Fristkalender Regel Ende argKalender)

/-! ## § 7: Nichtigkeit und Anfechtbarkeit -/

/-- Die Wirkung eines Vereinsbeschlusses. -/
inductive Wirkung where
  /-- Kein Verstoß: wirksam. -/
  | wirksam
  /-- Verstoß ohne gebotene Nichtigkeit, Frist läuft: wirksam bis zur erfolgreichen Anfechtung. -/
  | wirksamAnfechtbar
  /-- Verstoß ohne gebotene Nichtigkeit, Frist abgelaufen: endgültig wirksam. -/
  | wirksamUnanfechtbar
  /-- „von Anfang an“ unwirksam. -/
  | nichtig
  /-- Das Modell entscheidet nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Das Ende der Anfechtungsfrist: § 7 Satz 2 „binnen eines Jahres ab Beschlussfassung“, nach § 902 Abs 2 ABGB
    der entsprechende Tag des folgenden Jahres (fehlt er, der letzte Tag des Monats). Fällt er auf einen Samstag,
    Sonntag oder Feiertag, rückt das Ende auf den nächsten Werktag (`Grundlagen.Fristende`, `Regel.zivilrecht`;
    Annahme 2); am Karfreitag ist es bei offener Notifikation offen. -/
def anfechtungsfristEnde (k : Fristkalender) (beschluss : Datum) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k beschluss (fun d => plusJahre d 1)

/-- Ist eine Anfechtungsklage, die am Tag `klage` bei Gericht einlangt, rechtzeitig? `offen` nur, wenn das Ende am Karfreitag
    liegt und es darauf ankommt. -/
def anfechtungRechtzeitig (beschluss : Datum) (klage : Tag) (k : Fristkalender := argKalender) : Wertung :=
  (anfechtungsfristEnde k beschluss).rechtzeitig klage

/-- § 7: Die Wirkung eines Beschlusses zum Tag `heute`. `verstoss`: Der Beschluss verstößt gegen ein Gesetz, die
    Statuten oder die guten Sitten (Wertung). `nichtigkeitGeboten`: Inhalt und Zweck des verletzten Gesetzes oder
    die guten Sitten gebieten Nichtigkeit (Wertung). Ist eine der beiden Wertungen offen oder das Fristende nicht
    geklärt (Karfreitag), bleibt es offen. Liegt es nur am Karfreitag,
    ist der Beschluss jedenfalls nicht nichtig und bis dahin wirksam; offen ist, ob er noch anfechtbar ist. -/
def wirkung (verstoss nichtigkeitGeboten : Wertung) (beschluss : Datum) (heute : Tag)
    (k : Fristkalender := argKalender) : Wirkung :=
  match verstoss with
  | .nein => .wirksam
  | .offen => .offen
  | .ja =>
    (match nichtigkeitGeboten with
     | .ja => .nichtig
     | .offen => .offen
     | .nein =>
       (match anfechtungRechtzeitig beschluss heute k with
        | .ja => .wirksamAnfechtbar
        | .nein => .wirksamUnanfechtbar
        | .offen => .offen))

/-- Eine Klage, die bis zum rechnerischen Jahrestag einlangt, ist in jedem Kalender rechtzeitig: Die Verschiebung über freie
    Tage verlängert die Frist nur. -/
theorem anfechtung_bis_rechnerisch_rechtzeitig (k : Fristkalender) (beschluss : Datum) (klage : Tag)
    (h : klage ≤ (plusJahre beschluss 1).toTag) : anfechtungRechtzeitig beschluss klage k = .ja :=
  Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Grundlagen.HemmungFruehjahr2020.le_endeMonate_frueh _ _ _ _ _ h)

/-- Anwendung: Beschluss am 7. 3. 2026, Klage am Freitag, 5. 3. 2027. -/
example : anfechtungRechtzeitig ⟨2026, 3, 7⟩ (tagNr 2027 3 5) = .ja :=
  anfechtung_bis_rechnerisch_rechtzeitig _ _ _ (by decide +kernel)

/-- Jedes vom Beschluss betroffene Mitglied ist anfechtungsberechtigt. -/
def anfechtungsberechtigt (mitglied betroffen : Bool) : Bool := mitglied && betroffen

/-- RS0039040: Eine bloße Statutenverletzung, die kein bestimmtes Recht aus dem Vereinsverhältnis
    beeinträchtigt, begründet für sich kein Rechtsschutzinteresse (`nein`); sonst bleibt es offen (der Rechtssatz sagt nicht,
    wann es besteht). -/
def rechtsschutzinteresse (nurStatutenverletzung rechtBeeintraechtigt : Bool) : Wertung :=
  if nurStatutenverletzung && !rechtBeeintraechtigt then .nein else .offen

/-- Ein nichtiger Beschluss ist nichtig, gleich wie viel Zeit vergangen ist (keine Frist). -/
theorem nichtig_ohne_frist (b : Datum) (h h' : Tag) :
    wirkung .ja .ja b h = .nichtig ∧ wirkung .ja .ja b h' = .nichtig := ⟨rfl, rfl⟩

/-- Ist eine der Wertungen offen, ist die Wirkung offen (außer bei verneintem Verstoß). -/
theorem wirkung_offen (b : Datum) (h : Tag) :
    wirkung .offen .ja b h = .offen ∧ wirkung .ja .offen b h = .offen ∧ wirkung .offen .offen b h = .offen ∧
    wirkung .nein .offen b h = .wirksam := ⟨rfl, rfl, rfl, rfl⟩

/-- Ohne Verstoß ist der Beschluss wirksam, wie die Nichtigkeitswertung ausfällt. -/
theorem wirkung_ohne_verstoss (w : Wertung) (b : Datum) (h : Tag) : wirkung .nein w b h = .wirksam := by
  cases w <;> rfl

/-- Grenzen der Jahresfrist: Beschluss am 15. 3. 2026; Klage am Montag, 15. 3. 2027 noch rechtzeitig, am 16. 3. 2027
    nicht mehr. -/
theorem anfechtungsfrist_grenze :
    anfechtungRechtzeitig ⟨2026, 3, 15⟩ (tagNr 2027 3 15) = .ja ∧
    anfechtungRechtzeitig ⟨2026, 3, 15⟩ (tagNr 2027 3 16) = .nein ∧
    anfechtungRechtzeitig ⟨2026, 3, 15⟩ (tagNr 2027 3 14) = .ja := by
  decide +kernel

/-- Beschluss am 29. 2. 2028: Fristende Mittwoch, 28. 2. 2029 (der Tag fehlt im letzten Monat, § 902 Abs 2 ABGB). -/
theorem anfechtungsfrist_schalttag :
    anfechtungsfristEnde argKalender ⟨2028, 2, 29⟩ = .am (tagNr 2029 2 28) ∧
    anfechtungRechtzeitig ⟨2028, 2, 29⟩ (tagNr 2029 2 28) = .ja ∧
    anfechtungRechtzeitig ⟨2028, 2, 29⟩ (tagNr 2029 3 1) = .nein := by
  decide +kernel

/-- **Fristende am Wochenende** (Beschluss am 7. 3. 2026, das Jahr endet am Sonntag, 7. 3. 2027): Die Klage am Montag,
    8. 3. 2027 ist noch rechtzeitig, am 9. 3. nicht mehr; der Beschluss ist am 8. 3. noch anfechtbar. -/
theorem anfechtungsfrist_wochenende :
    anfechtungsfristEnde argKalender ⟨2026, 3, 7⟩ = .am (tagNr 2027 3 8) ∧
    anfechtungRechtzeitig ⟨2026, 3, 7⟩ (tagNr 2027 3 8) = .ja ∧
    anfechtungRechtzeitig ⟨2026, 3, 7⟩ (tagNr 2027 3 9) = .nein ∧
    wirkung .ja .nein ⟨2026, 3, 7⟩ (tagNr 2027 3 8) = .wirksamAnfechtbar := by
  decide +kernel

/-- **Karfreitag:** Beschluss am 26. 3. 2026, das Jahr endet am Karfreitag, 26. 3. 2027. Die Klage bis dahin ist
    rechtzeitig; am Ostermontag, 29. 3., und am Dienstag, 30. 3. 2027, ist es offen, solange die Notifikation des
    Karfreitags nicht geklärt ist; am 31. 3. ist sie verspätet. -/
theorem anfechtungsfrist_karfreitag :
    anfechtungRechtzeitig ⟨2026, 3, 26⟩ (tagNr 2027 3 26) = .ja ∧
    anfechtungRechtzeitig ⟨2026, 3, 26⟩ (tagNr 2027 3 29) = .offen ∧
    anfechtungRechtzeitig ⟨2026, 3, 26⟩ (tagNr 2027 3 30) = .offen ∧
    anfechtungRechtzeitig ⟨2026, 3, 26⟩ (tagNr 2027 3 31) = .nein ∧
    wirkung .ja .nein ⟨2026, 3, 26⟩ (tagNr 2027 3 29) = .offen := by
  decide +kernel

/-- Vor Fristende anfechtbar, nach Fristende endgültig wirksam; mit gebotener Nichtigkeit nichtig. -/
theorem wirkung_beispiele :
    wirkung .ja .nein ⟨2026, 3, 15⟩ (tagNr 2027 3 15) = .wirksamAnfechtbar ∧
    wirkung .ja .nein ⟨2026, 3, 15⟩ (tagNr 2027 3 16) = .wirksamUnanfechtbar ∧
    wirkung .ja .ja ⟨2026, 3, 15⟩ (tagNr 2030 1 1) = .nichtig ∧
    wirkung .nein .nein ⟨2026, 3, 15⟩ (tagNr 2030 1 1) = .wirksam := by
  decide +kernel

/-- Berechtigt ist nur das betroffene Mitglied. -/
theorem anfechtungsberechtigt_beispiele :
    anfechtungsberechtigt true true = true ∧ anfechtungsberechtigt true false = false ∧
    anfechtungsberechtigt false true = false := by
  decide

/-- Eine Statutenverletzung ohne beeinträchtigtes Recht begründet für sich kein Rechtsschutzinteresse. -/
theorem rechtsschutzinteresse_ohne_recht : rechtsschutzinteresse true false = .nein := rfl

/-! ## § 10: Vereinsversammlungen -/

/-- Der Zugang zu einer Versammlung des Vereins: Steht sie nur Mitgliedern offen, gelten diese nach § 10 als
    geladene Gäste (persönlich geladen, mit Einlasskontrolle); steht sie auch Nichtmitgliedern offen, ist sie
    nicht auf geladene Gäste beschränkt. -/
def vereinsZugang (offenFuerNichtmitglieder : Bool) : VersG.Begriff.Zugang :=
  if offenFuerNichtmitglieder then ⟨false, false⟩ else ⟨true, true⟩

/-- Die Anzeigepflicht einer Vereinsversammlung nach dem VersG: Einordnung (Definition der Versammlung, Zugang
    nach § 10 VerG), dann Ausnahmen der §§ 4, 5 VersG. -/
def vereinsversammlungPflicht (w : VersG.Begriff.Wertung) (z : VersG.Begriff.Zusammenkunft)
    (offenFuerNichtmitglieder : Bool) (v : VersG.Anzeige.Veranstaltungsart) : VersG.Anzeige.Pflicht :=
  VersG.Anzeige.pflicht (VersG.Begriff.einordnen w z (vereinsZugang offenFuerNichtmitglieder)) v

/-- Eine Mitgliederversammlung mit gemeinsamem Wirken (Debatte) ist eine Versammlung mit geladenen Gästen und
    nicht anzeigepflichtig; steht sie Nichtmitgliedern offen, ist sie anzeigepflichtig. -/
theorem vereinsversammlung_beispiele :
    vereinsversammlungPflicht {} ⟨30, .debatte, true⟩ false {} = .geladeneGaeste ∧
    vereinsversammlungPflicht {} ⟨30, .debatte, true⟩ true {} = .anzeigepflichtig := by
  decide

/-- Ohne gemeinsames Wirken ist es keine Versammlung, gleich wer kommen darf. -/
theorem vereinsversammlung_ohne_wirken (o : Bool) :
    vereinsversammlungPflicht {} ⟨30, .nurMeinungMitteilen, true⟩ o {} = .keineVersammlung := by
  cases o <;> decide

/-- Nur Mitglieder: nie anzeigepflichtig, für jede Versammlung und jede Ausnahme. -/
theorem vereinsversammlung_nur_mitglieder_nie_anzeigepflichtig (w : VersG.Begriff.Wertung)
    (z : VersG.Begriff.Zusammenkunft) (v : VersG.Anzeige.Veranstaltungsart) :
    vereinsversammlungPflicht w z false v ≠ .anzeigepflichtig := by
  unfold vereinsversammlungPflicht VersG.Begriff.einordnen
  by_cases h : VersG.Begriff.istVersammlung w z = true
  · simp [h, vereinsZugang, VersG.Begriff.Zugang.beschraenktAufGeladeneGaeste]
    unfold VersG.Anzeige.pflicht
    simp
    split <;> simp
  · simp [h]
    simp [VersG.Anzeige.pflicht]

/-! ## Ausschluss eines Mitglieds -/

/-- Die Lage eines Ausschlusses. `imStatutVorgesehen` und `grundImStatutAngefuehrt` sind Tatsachen aus den Statuten;
    der Rest sind Wertungen mit der Voreinstellung `offen`. -/
structure Ausschluss where
  /-- Die Statuten sehen den Ausschluss vor. -/
  imStatutVorgesehen : Bool
  /-- Die Statuten führen die Ausschließungsgründe an. -/
  grundImStatutAngefuehrt : Bool
  /-- Es liegt ein wichtiger Grund vor (RS0080399; strenger bei Monopolverein, unter Beachtung von Zweck und
      Zusammensetzung des Vereins, RS0080402). -/
  wichtigerGrund : Wertung := .offen
  /-- Die Tatsachen liegen weder weit zurück noch sind sie erst nachher eingetreten (RS0022285; nur bei nicht
      angeführten Gründen von Bedeutung). -/
  tatsachenZeitnah : Wertung := .offen
  /-- Das zuständige Organ hat beschlossen (Statuten, Verfahren). -/
  zustaendigesOrgan : Wertung := .offen
  deriving Repr

/-- Ergebnis der Prüfung. `rechtmaessig` ist nur das Ergebnis der Vorgaben des Modells (siehe Annahmen), `unwirksam`
    steht fest, `offen` ist weder das eine noch das andere. -/
inductive Ausschlussergebnis where
  | rechtmaessig
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- Die Voraussetzungen: ein wichtiger Grund; bei nicht angeführten Gründen auch die zeitnahen Tatsachen
    (RS0022285); und das zuständige Organ. Kleene-„und“. -/
def Ausschluss.voraussetzungen (a : Ausschluss) : Wertung :=
  Wertung.und (Wertung.und a.wichtigerGrund (if a.grundImStatutAngefuehrt then Wertung.ja else a.tatsachenZeitnah))
    a.zustaendigesOrgan

/-- Der Ausschluss ist nur aus wichtigen Gründen zulässig. Ist er im Statut nicht vorgesehen, bleibt es offen
    (Annahme 4). -/
def ausschlussPruefung (a : Ausschluss) : Ausschlussergebnis :=
  if a.imStatutVorgesehen then
    (match a.voraussetzungen with
     | .ja => .rechtmaessig
     | .nein => .unwirksam
     | .offen => .offen)
  else .offen

/-- Der Rechtsweg für die Unwirksamkeit des Ausschlusses: nach § 8 VerG, wenn das Schlichtungsverfahren beendet
    ist oder sechs Monate seit der Anrufung vergangen sind (`Statuten.rechtswegOffen`). -/
def rechtswegAusschluss (monateSeitAnrufung : Nat) (schlichtungBeendet : Bool) : Bool :=
  Statuten.rechtswegOffen monateSeitAnrufung schlichtungBeendet

/-- Ohne wichtigen Grund ist der Ausschluss unwirksam, wenn er im Statut vorgesehen ist (RS0080399),
    gleich wie die übrigen Wertungen ausfallen. -/
theorem ausschluss_ohne_wichtigen_grund (a : Ausschluss) (hs : a.imStatutVorgesehen = true)
    (h : a.wichtigerGrund = .nein) : ausschlussPruefung a = .unwirksam := by
  unfold ausschlussPruefung Ausschluss.voraussetzungen
  simp [hs, h, Wertung.und]

/-- Sind die Gründe nicht angeführt und die Tatsachen nicht zeitnah (weit zurückliegend oder erst nachher
    eingetreten), ist der Ausschluss unwirksam, auch bei wichtigem Grund (RS0022285). -/
theorem ausschluss_tatsachen_nicht_zeitnah (a : Ausschluss) (hs : a.imStatutVorgesehen = true)
    (hg : a.grundImStatutAngefuehrt = false) (h : a.tatsachenZeitnah = .nein) :
    ausschlussPruefung a = .unwirksam := by
  unfold ausschlussPruefung Ausschluss.voraussetzungen
  cases hw : a.wichtigerGrund <;> cases hz : a.zustaendigesOrgan <;> simp [hs, hg, h, Wertung.und]

/-- Ein offenes Ergebnis ist weder „rechtmäßig“ noch „unwirksam“: Ist etwa der wichtige Grund offen und
    nichts verneint, bleibt es offen. -/
theorem ausschluss_offen_ist_nicht_rechtmaessig :
    ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := true } = .offen ∧
    ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := true,
                         wichtigerGrund := .ja, zustaendigesOrgan := .offen } = .offen ∧
    ausschlussPruefung { imStatutVorgesehen := false, grundImStatutAngefuehrt := false,
                         wichtigerGrund := .ja, zustaendigesOrgan := .ja } = .offen := by
  decide

/-- Alle drei Ausgänge werden erreicht. -/
theorem ausschluss_alle_ausgaenge :
    ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := true,
                         wichtigerGrund := .ja, zustaendigesOrgan := .ja } = .rechtmaessig ∧
    ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := true,
                         wichtigerGrund := .nein } = .unwirksam ∧
    ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := false,
                         wichtigerGrund := .ja, tatsachenZeitnah := .offen, zustaendigesOrgan := .ja } = .offen ∧
    ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := false,
                         wichtigerGrund := .ja, tatsachenZeitnah := .ja, zustaendigesOrgan := .ja } = .rechtmaessig := by
  decide

/-- Die Rechtswegregel stimmt mit § 8 überein: nach sechs Monaten offen, vorher nur nach Ende der Schlichtung. -/
theorem rechtsweg_ausschluss :
    rechtswegAusschluss 6 false = true ∧ rechtswegAusschluss 5 false = false ∧ rechtswegAusschluss 1 true = true := by
  decide

/-- Frühjahr 2020: Beschluss am 25. März 2019, das Jahr endet mit den 40 Tagen am 4. Mai 2020. -/
example :
    anfechtungRechtzeitig ⟨2019, 3, 25⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) = .ja ∧
    anfechtungRechtzeitig ⟨2019, 3, 25⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 5) (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) = .nein := by decide +kernel

end AustrianLawLean.VerG.Mitgliedschaft

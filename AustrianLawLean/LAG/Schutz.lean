import AustrianLawLean.AngG.Zeugnis39
import AustrianLawLean.LAG.Abfertigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Landarbeitsgesetz 2021: Urlaubsaufzeichnungen, Abfertigung bei Teilpension, Zeugnis, Schutz vor Benachteiligung (§§ 104, 111a, 112 bis 116 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 104 (`NOR40232723`), § 111a (`NOR40270681`),
§ 112 (`NOR40232731`), § 113 (`NOR40273798`), § 114 (`NOR40232733`), § 115 (`NOR40245763`), § 116 (`NOR40232735`).

Zeitliche Geltung: § 113 Z 1 und 2 gelten seit 28. März 2024 (§ 430 Abs 11, BGBl. I Nr. 11/2024). Z 3 (zwingendes Entgelt) kam erst mit BGBl. I Nr. 111/2025 dazu
und gilt seit 30. Dezember 2025; die Fassung davor (`NOR40260847`) hat nur Z 1 und 2. Vor dem 28. März 2024 schützte § 113 (`NOR40232732`) nur Beschwerden und
Verfahren zur Freizügigkeit, das ist nicht gerechnet. § 111a seit 1. Jänner 2026 (§ 430 Abs 18), die übrigen seit 1. Juli 2021.

Zitate:
* **§ 112 Abs 1 Satz 1:** „Die Arbeitgeberin bzw. der Arbeitgeber ist verpflichtet, bei Beendigung des Arbeitsverhältnisses der Arbeitnehmerin bzw. dem Arbeitnehmer ein schriftliches Zeugnis über die Dauer und die Art der Arbeitsleistung auszustellen.“
* **§ 114 Abs 2 Satz 1:** „Werden Arbeitnehmerinnen und Arbeitnehmer wegen eines Verhaltens gemäß Abs. 1 gekündigt oder entlassen, können sie diese Kündigung oder Entlassung binnen zwei Wochen nach Zugang der Kündigung oder Entlassung bei Gericht anfechten.“
* **§ 115 Abs 4 Satz 2:** „Ist keine rechtzeitige Verständigung dieser Interessenvertretung erfolgt, so verlängert sich die Anfechtungsfrist nach Abs. 2 oder § 354 für die Sicherheitsvertrauensperson um den Zeitraum der verspäteten Verständigung, längstens jedoch auf einen Monat ab Zugang der Kündigung oder Entlassung.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. OGH-Rechtssätze im RIS (Justiz) je Paragraph unter „LAG §…“ am 2027-01-01 abgefragt, VwGH und VfGH nicht. Für §§ 104, 111a bis 113, 115 und 116 kein Treffer; zu § 114 nur RS0035188 (Parteifähigkeit des Betriebsrats), zur alten Zählung; nicht verwendet.

## Spannungen

* **Art:** Ergänzung. **Wortlaut:** § 113 verbietet Kündigung, Entlassung und Benachteiligung, nennt aber keine Rechtsfolge. **Modell:** nur das Verbot, keine Unwirksamkeit und keine Anfechtungsfrist.

## Vergleich mit anderen Gesetzen

§ 112 weicht von § 39 AngG ab: Das Zeugnis ist bei Beendigung ohne Verlangen auszustellen, und die Kosten trägt die Arbeitgeberseite; Eintragung und Ausfolgung werden aus `AngG.Zeugnis39` übernommen. § 113 gleicht § 7 AVRAG (andere Paragrafen in Z 2).
§ 114 und § 115 weichen von §§ 8 und 9 AVRAG ab: Anfechtung binnen **zwei Wochen** statt einer Woche. § 116 gleicht § 10 AVRAG.

## Nicht modelliert

* `@nicht-modelliert 20011524/p115/abs4/satz3: Rechte des Betriebsrats bleiben unberührt, ohne Rechtsfolge hier`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104, 111a, 112 bis 116 LAG (Aufzeichnungen, Teilpension, Zeugnis, Benachteiligungsverbot, Gefahr, Sicherheitskräfte, Kontrolle) | `lag_zeugnis_ohne_verlangen`, `lag_anfechtung_zwei_wochen`, `lag_svp_verlaengerung`, `lag_kontrolle_ausgaenge`

namespace AustrianLawLean.LAG.Schutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 104: Urlaubsaufzeichnungen -/

/-- § 104 Abs 1 und 2: Genügen die Aufzeichnungen? Nötig sind Antritt, Anrechnung und Urlaubsdauer (Z 1), genommene Zeit (Z 2), Urlaubsentgelt und Zahltag (Z 3) und, nur wenn das Urlaubsjahr nicht das Arbeitsjahr ist, die Umstellung (Z 4). Angaben aus anderen Aufzeichnungen genügen (Abs 2).
    @key 20011524/p104/abs1
    @key 20011524/p104/abs2 -/
def aufzeichnungenGenuegen (z1 z2 z3 urlaubsjahrWeichtAb z4 : Bool) : Bool := z1 && z2 && z3 && (!urlaubsjahrWeichtAb || z4)

/-! ## § 111a: Abfertigung bei Teilpension -/

/-- § 111a Abs 1: Welche Wochenarbeitszeit (in Minuten) zählt für die Abfertigung nach § 111 bei Teilpension nach § 4a APG? Die vor der Teilpension; folgt sie auf Altersteilzeit, Wiedereingliederungs- oder Bildungsteilzeit oder Herabsetzung nach §§ 63, 65, 66, die davor. `none`: Beendigung vor dem 1. Jänner 2026.
    @key 20011524/p111a/abs1/satz1
    @key 20011524/p111a/abs1/satz2 -/
def abfertigungsArbeitszeit (beendigung : Datum) (vorTeilpension : Nat) (vorMassnahme : Option Nat) : Option Nat :=
  if Datum.lt beendigung ⟨2026, 1, 1⟩ then none else some (vorMassnahme.getD vorTeilpension)

/-- § 111a Abs 2 mit § 111 Abs 5 und 7: Gebührt die Abfertigung, wenn jemand selbst kündigt, um bei einer anderen Arbeitgeberin bzw. einem anderen Arbeitgeber Teilpension zu beziehen? Ja, ab 1. Jänner 2026; der Austritt ohne wichtigen Grund ist ausgenommen.
    Sonst entscheidet § 111 allein (`Abfertigung.anspruch`). Anwendbarkeit und drei volle Arbeitsjahre (§ 111 Abs 1 bis 3) sind vorausgesetzt.
    @key 20011524/p111a/abs2 -/
def anspruchMitTeilpension (beendigung : Datum) (b : Abfertigung.Beendigung) (zurTeilpensionAnderswo abs7Fall abs7Z5 haushaltAufgehoben : Bool) : Abfertigung.Anspruch :=
  if b == .selbstkuendigung && zurTeilpensionAnderswo && !Datum.lt beendigung ⟨2026, 1, 1⟩ then .gebuehrt
  else Abfertigung.anspruch b abs7Fall abs7Z5 haushaltAufgehoben

/-! ## § 112: Zeugnis -/

/-- Wer die Kosten eines Zeugnisses trägt. -/
inductive Zeugnis where
  /-- Bei Beendigung: auszustellen, auf Kosten der Arbeitgeberseite. -/
  | bestehtKostenArbeitgeber
  /-- Während des Verhältnisses auf Verlangen: auszustellen, auf eigene Kosten (Interimszeugnis). -/
  | bestehtKostenArbeitnehmer
  /-- Während des Verhältnisses ohne Verlangen: kein Anspruch nach Abs 2. -/
  | keines
  deriving DecidableEq, Repr

/-- § 112 Abs 1 Satz 1 und 3, Abs 2: Zeugnis bei Beendigung ohne Verlangen; während des Verhältnisses nur auf Verlangen.
    @key 20011524/p112/abs1/satz1
    @key 20011524/p112/abs1/satz3
    @key 20011524/p112/abs2 -/
def zeugnis (beiBeendigung verlangt : Bool) : Zeugnis :=
  if beiBeendigung then .bestehtKostenArbeitgeber else if verlangt then .bestehtKostenArbeitnehmer else .keines

/-- § 112 Abs 1 Satz 2: Erschwerende Eintragungen sind unzulässig (wie § 39 AngG).
    @key 20011524/p112/abs1/satz2 -/
def eintragung (erschwert : Wertung) : Wertung := AngG.Zeugnis39.eintragung39 erschwert

/-- § 112 Abs 3: Verwahrte Zeugnisse sind auf Verlangen auszufolgen (wie § 39 Abs 3 AngG).
    @key 20011524/p112/abs3 -/
def ausfolgung (verlangt inVerwahrung : Bool) : Bool := AngG.Zeugnis39.ausfolgung39 verlangt inVerwahrung

/-! ## § 113: Benachteiligungsverbot -/

/-- Rechte, deren Geltendmachung § 113 schützt. -/
inductive Recht where
  /-- Z 1: Freizügigkeit (Art 45 AEUV, VO 492/2011, RL 2014/54/EU). -/
  | freizuegigkeit
  /-- Z 2: §§ 5 Abs 2 und 3, 6, 12 Abs 3 und 4. -/
  | nebenbeschaeftigungDienstscheinOderBildung
  /-- Z 3: zwingender Entgeltanspruch nach Gesetz, Verordnung oder Kollektivvertrag, auch das Verfahren. -/
  | zwingendesEntgelt
  | anderes
  deriving DecidableEq, Repr

/-- § 113: Ist Kündigung, Entlassung oder sonstige Benachteiligung verboten, weil sie Reaktion auf das Geltendmachen ist? Vor dem 28. März 2024 `offen`, für das zwingende Entgelt (Z 3) vor dem 30. Dezember 2025; für ein anderes Recht sagt § 113 nichts (`offen`).
    @key 20011524/p113/t1/satz1
    @key 20011524/p113/z1
    @key 20011524/p113/z2
    @key 20011524/p113/z3 -/
def verboten (tag : Datum) (r : Recht) (benachteiligt reaktionDarauf : Wertung) : Wertung :=
  if Datum.lt tag ⟨2024, 3, 28⟩ || (r == .zwingendesEntgelt && Datum.lt tag ⟨2025, 12, 30⟩) || r == .anderes then .offen else .und benachteiligt reaktionDarauf

/-! ## §§ 114, 115: Gefahr, Sicherheitsvertrauenspersonen -/

/-- § 114 Abs 1: Geschützt ist, wer bei ernster und unmittelbarer Gefahr den Gefahrenbereich verlässt, oder wer die sonst zuständigen Personen nicht erreicht und selbst Maßnahmen trifft, außer grob fahrlässig.
    @key 20011524/p114/abs1/satz1
    @key 20011524/p114/abs1/satz2 -/
def geschuetzt114 (ernstUnmittelbar verlassen zustaendigeNichtErreicht massnahmenGetroffen : Bool) (grobFahrlaessig : Wertung) : Wertung :=
  if !ernstUnmittelbar then .offen
  else if verlassen then .ja
  else if zustaendigeNichtErreicht && massnahmenGetroffen then .nicht grobFahrlaessig
  else .offen

/-- § 114 Abs 2 und § 115 Abs 2: Rechtzeitige Anfechtung binnen zwei Wochen ab Zugang der Kündigung oder Entlassung (AVRAG: eine Woche). Fällt der letzte Tag auf ein Wochenende oder einen Feiertag: beide Lesarten.
    @key 20011524/p114/abs2/satz1
    @key 20011524/p115/abs2/satz1 -/
def anfechtungRechtzeitig (zugang klage : Datum) : Wertung := Fristende.rechtzeitigMitOderOhneVerschiebung (zugang.plusTage 14) klage

/-- § 114 Abs 2 Satz 2, Abs 3 und § 115 Abs 2 Satz 2, Abs 3: Die Anfechtung hat Erfolg (Kündigung oder Entlassung rechtsunwirksam), wenn der Grund geschützt ist, er glaubhaft gemacht wird und kein anderes Motiv wahrscheinlicher war.
    @key 20011524/p114/abs2/satz2
    @key 20011524/p114/abs3/satz1
    @key 20011524/p114/abs3/satz2
    @key 20011524/p115/abs2/satz2
    @key 20011524/p115/abs3/satz1
    @key 20011524/p115/abs3/satz2 -/
def anfechtungErfolg (geschuetzt glaubhaft anderesMotivWahrscheinlicher : Wertung) : Wertung :=
  .und geschuetzt (.und glaubhaft (.nicht anderesMotivWahrscheinlicher))

/-- § 115 Abs 1 und 2: Geschützt: Sicherheitsvertrauensperson, Sicherheitsfachkraft, Arbeitsmediziner samt Fach- und Hilfspersonal, arbeitsmedizinischer Fachdienst; Anfechtung nach Abs 2 nur, wer nicht dem Kündigungsschutz nach § 354 Abs 3 Z 1 lit i unterliegt und wegen der Tätigkeit gekündigt oder entlassen wurde.
    @key 20011524/p115/abs1
    @key 20011524/p115/abs2/satz1 -/
def anfechtbar115 (geschuetzteFunktion unter354lit_i : Bool) (wegenDerTaetigkeit : Wertung) : Wertung :=
  if !geschuetzteFunktion || unter354lit_i then .offen else wegenDerTaetigkeit

/-- § 115 Abs 4: Letzter Tag der Anfechtungsfrist (rechnerisch) für eine Sicherheitsvertrauensperson: zwei Wochen plus die Tage der verspäteten Verständigung, höchstens ein Monat ab Zugang.
    @key 20011524/p115/abs4/satz1
    @key 20011524/p115/abs4/satz2 -/
def fristEndeSVP (zugang : Datum) (verspaetungTage : Nat) : Datum :=
  let verlaengert := zugang.plusTage (14 + verspaetungTage)
  let hoechst := zugang.plusMonate 1
  if Datum.le verlaengert hoechst then verlaengert else hoechst

/-- § 115 Abs 4: Rechtzeitigkeit für die Sicherheitsvertrauensperson; freier letzter Tag wie oben.
    @key 20011524/p115/abs4/satz2 -/
def anfechtungRechtzeitigSVP (zugang klage : Datum) (verspaetungTage : Nat) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (fristEndeSVP zugang verspaetungTage) klage

/-! ## § 116: Kontrollmaßnahmen -/

/-- § 116 Abs 1: Maßnahmen, welche die Menschenwürde berühren, sind unzulässig, außer eine Betriebsvereinbarung regelt sie oder es gibt keinen Betriebsrat und die Arbeitnehmerin bzw. der Arbeitnehmer stimmt zu. Berührt sie die Würde nicht, sagt § 116 nichts.
    @key 20011524/p116/abs1 -/
def kontrolleUnzulaessig (beruehrtWuerde : Wertung) (betriebsvereinbarung betriebsrat zustimmung : Bool) : Wertung :=
  .und beruehrtWuerde (.ofBool (!(betriebsvereinbarung || (!betriebsrat && zustimmung))))

/-- § 116 Abs 2: Die Zustimmung ist jederzeit schriftlich ohne Frist kündbar, sofern nichts über ihre Dauer schriftlich vereinbart ist.
    @key 20011524/p116/abs2 -/
def zustimmungKuendbar (schriftlicheDauerVereinbarung schriftlichGekuendigt : Bool) : Wertung :=
  if schriftlicheDauerVereinbarung then .offen else .ofBool schriftlichGekuendigt

/-! ## Sätze -/

/-- Befund (§ 112 gegen § 39 AngG): Bei Beendigung besteht die Pflicht ohne Verlangen und auf Kosten des Betriebs; während des Verhältnisses nur auf Verlangen und auf eigene Kosten. -/
theorem lag_zeugnis_ohne_verlangen :
    zeugnis true false = .bestehtKostenArbeitgeber ∧ zeugnis true true = .bestehtKostenArbeitgeber ∧
    zeugnis false true = .bestehtKostenArbeitnehmer ∧ zeugnis false false = .keines ∧
    eintragung .ja = .nein ∧ eintragung .nein = .ja ∧ ausfolgung true true = true ∧ ausfolgung false true = false ∧ ausfolgung true false = false := by decide

/-- Befund (§ 114 Abs 2, § 115 Abs 2): Zugang 1. März 2027: Klage am 15. März rechtzeitig, am 16. März nicht; Zugang 2. Jänner 2027, letzter Tag Samstag 16. Jänner: am 18. offen. -/
theorem lag_anfechtung_zwei_wochen :
    anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    anfechtungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 18⟩ = .offen := by decide +kernel

/-- Befund (§ 115 Abs 4): Fünf Tage Verspätung verlängern auf den 20. März, 30 Tage nicht über den 1. April (ein Monat ab Zugang). -/
theorem lag_svp_verlaengerung :
    fristEndeSVP ⟨2027, 3, 1⟩ 0 = ⟨2027, 3, 15⟩ ∧ fristEndeSVP ⟨2027, 3, 1⟩ 5 = ⟨2027, 3, 20⟩ ∧ fristEndeSVP ⟨2027, 3, 1⟩ 30 = ⟨2027, 4, 1⟩ ∧
    anfechtungRechtzeitigSVP ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 30 = .ja ∧ anfechtungRechtzeitigSVP ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ 30 = .nein := by decide +kernel

/-- Befund (§ 116): Ohne Betriebsrat genügt die Zustimmung; mit Betriebsrat nur die Betriebsvereinbarung. -/
theorem lag_kontrolle_ausgaenge :
    kontrolleUnzulaessig .ja false false false = .ja ∧ kontrolleUnzulaessig .ja false false true = .nein ∧
    kontrolleUnzulaessig .ja false true true = .ja ∧ kontrolleUnzulaessig .ja true true false = .nein ∧
    kontrolleUnzulaessig .nein false true false = .nein ∧ kontrolleUnzulaessig .offen false true false = .offen ∧
    zustimmungKuendbar false true = .ja ∧ zustimmungKuendbar false false = .nein ∧ zustimmungKuendbar true true = .offen := by decide

/-- Befund: Weitere Ausgänge der §§ 104, 111a, 113 bis 115. -/
theorem lag_schutz_beispiele :
    aufzeichnungenGenuegen true true true false false = true ∧ aufzeichnungenGenuegen true true true true false = false ∧
    aufzeichnungenGenuegen true true true true true = true ∧ aufzeichnungenGenuegen false true true false false = false ∧
    aufzeichnungenGenuegen true false true false false = false ∧ aufzeichnungenGenuegen true true false false false = false ∧
    abfertigungsArbeitszeit ⟨2025, 12, 31⟩ 1200 none = none ∧ abfertigungsArbeitszeit ⟨2026, 1, 1⟩ 1200 none = some 1200 ∧
    abfertigungsArbeitszeit ⟨2027, 1, 1⟩ 1200 (some 2400) = some 2400 ∧
    anspruchMitTeilpension ⟨2027, 1, 1⟩ .selbstkuendigung true false false false = .gebuehrt ∧ anspruchMitTeilpension ⟨2027, 1, 1⟩ .unberechtigterAustritt true false false false = .gebuehrtNicht ∧
    anspruchMitTeilpension ⟨2027, 1, 1⟩ .selbstkuendigung false false false false = .gebuehrtNicht ∧ anspruchMitTeilpension ⟨2027, 1, 1⟩ .selbstkuendigung false true false false = .gebuehrt ∧
    anspruchMitTeilpension ⟨2025, 12, 31⟩ .selbstkuendigung true false false false = .gebuehrtNicht ∧ anspruchMitTeilpension ⟨2026, 1, 1⟩ .selbstkuendigung true false false false = .gebuehrt ∧
    anspruchMitTeilpension ⟨2027, 1, 1⟩ .selbstkuendigung false true true true = .gebuehrtNicht ∧ anspruchMitTeilpension ⟨2027, 1, 1⟩ .kuendigungArbeitgeber false false false false = .gebuehrt ∧
    verboten ⟨2027, 1, 1⟩ .zwingendesEntgelt .ja .ja = .ja ∧ verboten ⟨2027, 1, 1⟩ .freizuegigkeit .ja .nein = .nein ∧
    verboten ⟨2027, 1, 1⟩ .nebenbeschaeftigungDienstscheinOderBildung .ja .offen = .offen ∧ verboten ⟨2027, 1, 1⟩ .anderes .ja .ja = .offen ∧
    verboten ⟨2025, 12, 29⟩ .zwingendesEntgelt .ja .ja = .offen ∧ verboten ⟨2025, 12, 30⟩ .zwingendesEntgelt .ja .ja = .ja ∧
    verboten ⟨2024, 3, 27⟩ .freizuegigkeit .ja .ja = .offen ∧ verboten ⟨2024, 3, 28⟩ .freizuegigkeit .ja .ja = .ja ∧
    geschuetzt114 true true false false .ja = .ja ∧ geschuetzt114 false true false false .nein = .offen ∧
    geschuetzt114 true false true true .nein = .ja ∧ geschuetzt114 true false true true .ja = .nein ∧ geschuetzt114 true false false true .nein = .offen ∧
    geschuetzt114 true false true false .nein = .offen ∧ anfechtungErfolg .ja .ja .nein = .ja ∧ anfechtungErfolg .ja .ja .ja = .nein ∧
    anfechtungErfolg .ja .nein .nein = .nein ∧ anfechtungErfolg .nein .ja .nein = .nein ∧
    anfechtbar115 true false .ja = .ja ∧ anfechtbar115 true true .ja = .offen ∧ anfechtbar115 false false .ja = .offen ∧ anfechtbar115 true false .nein = .nein := by decide

end AustrianLawLean.LAG.Schutz

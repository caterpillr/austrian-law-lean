import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Versicherungszeiten bei strafrechtlicher Entschädigung und nach einer internationalen Organisation (§§ 506a und 506b ASVG)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 506a (`NOR40110558`), § 506b
(`NOR40027969`).

Zitate:
* **§ 506a ASVG:** „gelten, sofern der Versicherte vor der Anhaltung Beitragszeiten oder Ersatzzeiten in der Pensionsversicherung nach diesem Bundesgesetz erworben hat, als Versicherungszeiten, und zwar die vor dem Zeitpunkt, ab dem von der betreffenden Versichertengruppe erstmals Beiträge entrichtet werden konnten, gelegenen Anhaltungszeiten als Ersatzzeiten und die nach diesem Zeitpunkt gelegenen Anhaltungszeiten als Beitragszeiten der Pflichtversicherung.“
* **§ 506a ASVG:** „Als Tagesbeitragsgrundlage für die Bemessung der Beiträge und für die Leistungen der Pensionsversicherung gilt der 360. Teil der Summe der Beitragsgrundlagen des letzten Kalenderjahres vor dem Ausscheiden aus der Pflichtversicherung, wenn die Pflichtversicherung das gesamte Kalenderjahr hindurch bestanden hat“
* **§ 506b Abs 1 ASVG:** „Beendet eine Person österreichischer Staatsangehörigkeit ein im Interesse der Republik Österreich gelegenes Dienstverhältnis zu einer internationalen Organisation“
* **§ 506b Abs 3 ASVG:** „22,8 vH des auf den Monat entfallenden Bruttobezuges, auf den die Person im letzten Monat vor Beendigung des Dienstverhältnisses Anspruch gehabt hat, höchstens vom 30fachen der im Zeitpunkt der Beendigung des Dienstverhältnisses in Geltung gestandenen Höchstbeitragsgrundlage“
* **§ 506b Abs 7 ASVG:** „Die Beiträge nach Abs. 1 sind innerhalb von 18 Monaten nach Beendigung des Dienstverhältnisses zu einer internationalen Organisation zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* OGH (RIS Justiz): Norm ‚ASVG §506a‘ ein Rechtssatz, gelesen: RS0053267: »Gegen die Regelung der Berücksichtigung von Haftzeiten nur unter bestimmten, im ASVG umschriebenen Voraussetzungen bestehen keine verfassungsrechtlichen Bedenken.« Zu § 506b nichts unter der Norm (null Treffer).
* VwGH: Norm ‚ASVG §506a‘ sechs Treffer (alle zum Bereich §§ 500 bis 506a oder zu § 502; kein eigener Satz zu § 506a gelesen), ‚ASVG §506b‘ null. VfGH je null.
  Die Volltextsuche wurde nicht durchgeführt.

## Spannungen

**Wortlautfragen**

* Ob der Tag, ab dem erstmals Beiträge entrichtet werden konnten, selbst zu den Beitragszeiten gehört, sagt der Text nicht ausdrücklich; gelesen als ab diesem Tag.
* § 506b Abs 7 sagt nicht, was bei Fristversäumnis gilt und ob ein Fristende am freien Tag rückt.
* § 506b Abs 3 sagt nicht, wie zu runden ist; das Modell gibt den Betrag als Bruch.

## Befunde

* **Die Beitragsgrundlage nach § 506b ist gedeckelt (`asvg_506b_deckel`):** Mit 7 410 Euro (30 mal 247 Euro, Stand 2027) sind
  höchstens 1 689,48 Euro je Monat zu zahlen.
* **Die 18-Monats-Frist klemmt am Monatsende (`asvg_506b_frist`):** Nach einem Dienstende am 31. August 2026 endet sie rechnerisch
  am 29. Februar 2028.

## Annahmen

(1) Beträge in Cent. (2) Die tägliche Höchstbeitragsgrundlage ist Eingabe; die Beispiele nehmen 231 Euro (2026) und 247 Euro (2027).
(3) Die Verschiebung eines Fristendes an einem freien Tag ist offen (`Grundlagen.MaterielleFrist.inFristVerschiebungOffen`).
(4) Mutation: Der einzige Überlebende bei `fristgerecht506b` (Karfreitag `.ja` statt `.offen`) ist gleichwertig, weil die Funktion jedes
nicht verneinte Ergebnis nach dem Ende als offen ausgibt.

## Nicht modelliert

* @nicht-modelliert 10008147/p506a/s1/satz3: Die Zeiten gelten im Zweig der letzten Zeit vor der Anhaltung; der Zweig ist selbst die Eingabe, eine Funktion gäbe nur die Eingabe zurück.
* @nicht-modelliert 10008147/p506b/abs6: Antragsstelle Pensionsversicherungsanstalt: Zuständigkeit.
* Die Entschädigung nach dem Strafrechtlichen Entschädigungsgesetz 2005 selbst (StEG 2005 nicht modelliert); Anerkennung und Zuerkennung sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 506a und 506b ASVG (Zeiten nach Anhaltung und nach internationaler Organisation), OGH RS0053267 | `asvg_506b_deckel`, `asvg_506b_frist`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.ZeitenErwerb506a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 506a: strafrechtliche Entschädigung -/

/-- Die Art der Versicherungszeit nach § 506a. -/
inductive ZeitArt where
  | keine
  | ersatzzeit
  | beitragszeit
  | offen
  deriving DecidableEq, Repr

/-- § 506a: Anhaltung mit anerkanntem (§ 9 StEG 2005) oder gerichtlich rechtskräftig zuerkanntem Entschädigungsanspruch.

    @key p506a/t1/satz1
    @key p506a/z1
    @key p506a/z2 -/
def anhaltungErfasst (anerkannt9StEG gerichtlichZuerkannt : Wertung) : Wertung := oder anerkannt9StEG gerichtlichZuerkannt

/-- § 506a Schlussteil Satz 1: Versicherungszeit nur bei Zeiten in der Pensionsversicherung vor der Anhaltung; vor dem Tag, ab dem die Gruppe
Beiträge entrichten konnte, Ersatzzeit, sonst Beitragszeit der Pflichtversicherung.

    @key p506a/s1/satz1 -/
def zeitArt (anhaltungErfasstW zeitenVorAnhaltung : Wertung) (anhaltungstag beitraegeMoeglichAb : Datum) : ZeitArt :=
  match und anhaltungErfasstW zeitenVorAnhaltung with
  | .ja => if anhaltungstag.lt beitraegeMoeglichAb then .ersatzzeit else .beitragszeit
  | .nein => .keine
  | .offen => .offen

/-- § 506a Schlussteil Satz 2: Die auf die Beitragszeiten entfallenden Beiträge hat der Bund nachzuentrichten. Über Ersatzzeiten und
Zeiten, die nicht gelten, sagt der Satz nichts.

    @key p506a/s1/satz2 -/
def bundZahltBeitraege : ZeitArt → Wertung
  | .beitragszeit => ja
  | .ersatzzeit | .keine | .offen => .offen

/-- § 506a Schlussteil Satz 4: 360. Teil der Jahressumme, wenn die Pflichtversicherung das ganze Jahr bestand, sonst geteilt durch die Tage
der Pflichtversicherung in diesem Jahr; `none`: keine Tage.

    @key p506a/s1/satz4 -/
def tagesbeitragsgrundlage (summeCent pflichtversicherteTage : Nat) (ganzesJahr : Bool) : Option Rat :=
  if ganzesJahr then some ((summeCent : Rat) / 360)
  else if pflichtversicherteTage = 0 then none
  else some ((summeCent : Rat) / (pflichtversicherteTage : Rat))

/-- § 506a Schlussteil Satz 4 und 5: das letzte Kalenderjahr vor dem Ausscheiden; gab es Beitragszeiten nur im Jahr des Beginns der Anhaltung,
dieses Jahr.

    @key p506a/s1/satz4
    @key p506a/s1/satz5 -/
def massgeblichesJahr (letztesJahrVorAusscheiden beginnjahrAnhaltung : Nat) (nurImBeginnjahr : Bool) : Nat :=
  if nurImBeginnjahr then beginnjahrAnhaltung else letztesJahrVorAusscheiden

/-! ## § 506b: internationale Organisation -/

/-- § 506b Abs 1: österreichische Staatsangehörigkeit, im Interesse der Republik gelegenes Dienstverhältnis, beendet. Gilt für die Person und
ihre anspruchsberechtigten Hinterbliebenen.

    @key p506b/abs1 -/
def nachentrichtungsrecht506b (oesterreicher imInteresseDerRepublik beendet : Wertung) : Wertung :=
  und oesterreicher (und imInteresseDerRepublik beendet)

/-- § 506b Abs 2: ausgeschlossen, soweit die Zeit schon als Versicherungszeit oder für einen Ruhegenuss zu berücksichtigen ist (Monate).

    @key p506b/abs2 -/
def erwerbbareMonate (dienstMonate schonBeruecksichtigteMonate : Nat) : Nat := dienstMonate - schonBeruecksichtigteMonate

/-- § 506b Abs 3 und 4: Bruttobezug, höchstens das 30fache der täglichen Höchstbeitragsgrundlage (Cent). Nach Abs 3 gilt die
Höchstbeitragsgrundlage bei Beendigung, nach Abs 4 die jeweilige des Versicherungsmonats.

    @key p506b/abs3
    @key p506b/abs4 -/
def beitragsgrundlage506b (monatsbruttoCent hbgTagCent : Nat) : Nat := min monatsbruttoCent (30 * hbgTagCent)

/-- § 506b Abs 3: 22,8 vH je Monat auf die gedeckelte Grundlage (Cent, ohne Rundung).

    @key p506b/abs3 -/
def beitragJeMonat506bCent (monatsbruttoCent hbgTagCent : Nat) : Rat :=
  (beitragsgrundlage506b monatsbruttoCent hbgTagCent : Rat) * 228 / 1000

/-- § 506b Abs 5: Für die Weiterversicherung steht das Ausscheiden aus der Organisation dem Ausscheiden aus der Pflichtversicherung gleich.

    @key p506b/abs5 -/
def ausgeschiedenFuerWeiterversicherung (ausPflichtversicherung ausInternationalerOrganisation : Wertung) : Wertung :=
  oder ausPflichtversicherung ausInternationalerOrganisation

/-- § 506b Abs 7: rechnerisches Ende der Zahlungsfrist, 18 Monate nach Ende des Dienstverhältnisses.

    @key p506b/abs7 -/
def zahlungsfrist506b (dienstende : Datum) : Datum := dienstende.plusMonate 18

/-- § 506b Abs 7: Ist die Zahlung in der Frist? Nach dem rechnerischen Ende bleibt ein freier Tag offen.

    @key p506b/abs7 -/
def fristgerecht506b (dienstende zahlung : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (zahlungsfrist506b dienstende) zahlung

/-- Wofür § 506b Abs 8 die Zeiten zählt. -/
inductive KvZweck where
  | beginnSelbstversicherung16
  | wartezeit124
  | anderes
  deriving DecidableEq, Repr

/-- § 506b Abs 8: Zeiten in der Organisation zählen für den Beginn der Selbstversicherung in der Krankenversicherung (§ 16) und die Wartezeit
(§ 124) wie Pflichtversicherungszeiten in Österreich. Über andere Zwecke sagt der Satz nichts.

    @key p506b/abs8 -/
def zaehltAlsKvPflichtzeit (inInternationalerOrganisation : Wertung) : KvZweck → Wertung
  | .beginnSelbstversicherung16 | .wartezeit124 => inInternationalerOrganisation
  | .anderes => offen

/-! ## Sätze und Beispiele -/

/-- § 506a: Art der Zeit um den Tag, ab dem Beiträge möglich waren. -/
theorem asvg_506a_zeitart :
    anhaltungErfasst ja nein = ja ∧ anhaltungErfasst nein ja = ja ∧ anhaltungErfasst nein nein = nein ∧
    anhaltungErfasst nein offen = offen ∧
    zeitArt ja ja ⟨1955, 12, 31⟩ ⟨1956, 1, 1⟩ = .ersatzzeit ∧ zeitArt ja ja ⟨1956, 1, 1⟩ ⟨1956, 1, 1⟩ = .beitragszeit ∧
    zeitArt ja nein ⟨2020, 1, 1⟩ ⟨1956, 1, 1⟩ = .keine ∧ zeitArt offen ja ⟨2020, 1, 1⟩ ⟨1956, 1, 1⟩ = .offen ∧
    bundZahltBeitraege .beitragszeit = ja ∧ bundZahltBeitraege .ersatzzeit = offen ∧ bundZahltBeitraege .keine = offen ∧
    bundZahltBeitraege .offen = offen := by decide +kernel

/-- § 506a: Tagesbeitragsgrundlage und maßgebliches Jahr. Bei ganzjähriger Versicherung wird durch 360 geteilt, nicht durch 365 Tage. -/
theorem asvg_506a_tagesgrundlage :
    tagesbeitragsgrundlage 3600000 365 true = some 10000 ∧ tagesbeitragsgrundlage 1800000 180 false = some 10000 ∧
    tagesbeitragsgrundlage 1800000 0 false = none ∧
    massgeblichesJahr 2024 2025 false = 2024 ∧ massgeblichesJahr 2024 2025 true = 2025 := by decide +kernel

/-- § 506b: Recht, Ausschluss und Gleichstellungen. -/
theorem asvg_506b_voraussetzungen :
    nachentrichtungsrecht506b ja ja ja = ja ∧ nachentrichtungsrecht506b nein ja ja = nein ∧ nachentrichtungsrecht506b ja nein ja = nein ∧
    nachentrichtungsrecht506b ja ja nein = nein ∧ nachentrichtungsrecht506b ja offen ja = offen ∧
    erwerbbareMonate 36 12 = 24 ∧ erwerbbareMonate 36 40 = 0 ∧
    ausgeschiedenFuerWeiterversicherung nein ja = ja ∧ ausgeschiedenFuerWeiterversicherung nein nein = nein ∧
    zaehltAlsKvPflichtzeit ja .beginnSelbstversicherung16 = ja ∧ zaehltAlsKvPflichtzeit ja .wartezeit124 = ja ∧
    zaehltAlsKvPflichtzeit ja .anderes = offen ∧ zaehltAlsKvPflichtzeit offen .wartezeit124 = offen := by decide

/-- § 506b Abs 3: Deckel bei 30 mal Höchstbeitragsgrundlage: 7 410 Euro (2027) ergeben 1 689,48 Euro je Monat; darunter zählt der Bezug. -/
theorem asvg_506b_deckel :
    beitragsgrundlage506b 1000000 24700 = 741000 ∧ beitragsgrundlage506b 500000 24700 = 500000 ∧
    beitragJeMonat506bCent 1000000 24700 = (168948 : Rat) ∧ beitragJeMonat506bCent 500000 24700 = (114000 : Rat) ∧
    beitragsgrundlage506b 1000000 23100 = 693000 := by decide +kernel

/-- § 506b Abs 7: 18 Monate, mit Klemmung am Monatsende, und freier Tag offen. -/
theorem asvg_506b_frist :
    zahlungsfrist506b ⟨2026, 8, 31⟩ = ⟨2028, 2, 29⟩ ∧ zahlungsfrist506b ⟨2025, 6, 30⟩ = ⟨2026, 12, 30⟩ ∧
    fristgerecht506b ⟨2025, 6, 30⟩ ⟨2026, 12, 30⟩ = ja ∧ fristgerecht506b ⟨2025, 6, 30⟩ ⟨2026, 12, 31⟩ = nein ∧
    fristgerecht506b ⟨2025, 6, 3⟩ ⟨2026, 12, 3⟩ = ja ∧ fristgerecht506b ⟨2025, 6, 3⟩ ⟨2026, 12, 4⟩ = nein ∧
    fristgerecht506b ⟨2025, 6, 5⟩ ⟨2026, 12, 7⟩ = offen := by decide +kernel

end AustrianLawLean.ASVG.ZeitenErwerb506a

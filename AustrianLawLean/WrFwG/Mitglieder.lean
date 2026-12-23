import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Wiener Feuerwehrgesetz: Aufnahme, Austritt, Ausschluss und Funktionsdauer in der Freiwilligen Feuerwehr

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20000067, Wiener Feuerwehrgesetz, W-FWG,
zuletzt geändert durch LGBl. Nr. 43/2025). Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 5 Abs 4** (`LWI40012570`): „Die Voraussetzungen der Aufnahme in eine Freiwillige Feuerwehr sind der ständige Wohnsitz in dem
  betreffenden Gebiet, ein Mindestalter von 17 und ein Höchstalter von 50 Jahren, die körperliche und geistige Eignung für den
  Feuerwehrdienst und ein guter Leumund. Personen, die wegen eines Verbrechens überhaupt oder wegen einer Übertretung des Diebstahls,
  der Veruntreuung, der Teilnahme daran oder des Betruges verurteilt wurden, gelten bis zur Tilgung der Verurteilung nicht als
  geeignet. Minderjährige dürfen nur mit Zustimmung der gesetzlichen Vertreterin bzw. des gesetzlichen Vertreters aufgenommen
  werden.“
* **§ 12 Abs 3** (`LWI40012577`): „Der Austritt ist der Behörde durch schriftliche Erklärung bekanntzugeben; er tritt vier Wochen nach
  Einlangen der Erklärung in Wirksamkeit.“
* **§ 12 Abs 4** (`LWI40012577`): „Der Ausschluß ist zu verfügen a) bei wiederholten groben Pflichtverletzungen; b) bei Verlust des
  guten Leumundes sowie bei Verurteilung wegen eines Verbrechens überhaupt oder wegen einer Übertretung des Diebstahls, der
  Veruntreuung, der Teilnahme daran oder des Betruges.“
* **§ 8 Abs 2** (`LWI40012573`): „Die Kommandantinnen bzw. Kommandanten sowie deren Stellvertreterinnen bzw. Stellvertreter sind nach
  Dreiervorschlägen, die von den Angehörigen der Freiwilligen Feuerwehren auf Grund eines mit Stimmenmehrheit gefassten Beschlusses
  erstattet werden, von der Landesfeuerwehrkommandantin bzw. vom Landesfeuerwehrkommandanten jeweils für fünf Jahre zu bestellen
  (§ 17 Abs. 4).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "W-FWG §5" --gericht Vwgh` (0 Treffer) und `ris.py judikatur --suchworte "Feuerwehrgesetz Aufnahme Mitglied" --gericht Vwgh` (0 Treffer). Ein Rechtssatz zu § 5 Abs 4, § 8 Abs 2 oder § 12 W-FWG wurde nicht gefunden; die Abkürzung, unter der das RIS die Norm führt, kann abweichen. Eine Rechtsprechungsaussage trifft dieses Modul deshalb nicht. Am 22. Dezember 2026 zusätzlich beim VwGH mit den Suchworten ‚Freiwillige Feuerwehr Mitglied Ausschluss‘ und ‚Freiwillige Feuerwehr Aufnahme‘ gesucht: keine Treffer.

## Befunde

* **Das Alterfenster der Aufnahme (`aufnahmealter_fenster`, `aufnahmealter_grenzen`):** Aufgenommen werden darf, wer das 17. Lebensjahr
  vollendet und das 51. noch nicht vollendet hat. Das ist eine **Lesart** von „Höchstalter von 50 Jahren“: Der Wortlaut sagt nicht,
  ob am Tag des 50. Geburtstags oder bis zum Vortag des 51. Geburtstags aufgenommen werden darf; `hoechstalter_lesarten` zeigt den
  Unterschied am 50. Geburtstag.
* **Siebzehnjährige brauchen immer die Zustimmung (`minderjaehrige_brauchen_zustimmung`):** Das Mindestalter 17 liegt unter der
  Volljährigkeit (18); jede Person im Alter von 17 Jahren ist minderjährig, ihre Aufnahme ohne Zustimmung der gesetzlichen Vertretung ist ausgeschlossen.
* **Feststehend schlägt offen (`verurteilung_schlaegt_offen`, `aufnahme_monoton`):** Steht eine Verurteilung nach § 5 Abs 4 Satz 2 fest,
  ist die Aufnahme „nein“, auch wenn Eignung und Leumund noch offen sind; sonst, wenn keine andere Voraussetzung fehlt und keine
  Wertung verneint ist, bleibt das Ergebnis offen, solange eine der beiden Wertungen offen ist; es folgt ihnen monoton.
* **Austritt:** Der Austritt wirkt 28 Tage nach Einlangen der Erklärung, also am selben Wochentag vier Wochen später.

**Annahmen:** Das Alter wird nach § 903 Satz 1 ABGB mit dem Beginn des Geburtstags vollendet (`Datum.vollendetAmAnfang`); die
„Verurteilung“ und ihre Tilgung sind Tatsachen, die der Aufrufer feststellt.

## Nicht modelliert

* § 5 Abs 1 bis 3 und 5 (Aufstellung, Aufruf, Nachweis der Eignung durch amtsärztliches Zeugnis), § 6 (Rechtsstellung), § 7 (Gelöbnis), § 9 bis 11
  (Vorgesetzte, Pflichten, Rechte), § 12 Abs 1 und 2 (ehrenvolle Entlassung), § 13 (Auflassung), § 17 (Zuständigkeiten).
* Was „guter Leumund“ und „körperliche und geistige Eignung“ im Einzelnen verlangen (Wertungen, hier Parameter); die Verfahren der Aufnahme und des Ausschlusses.
* Der Dreiervorschlag und die Mehrheit bei der Bestellung der Kommandantinnen und Kommandanten (§ 8 Abs 2 Satz 1).
* Fristenlauf mit Sonn- und Feiertagen beim Austritt (ein Wirksamkeitstermin, keine Frist für eine Handlung).
* Die Gesamtfassung des W-FWG (Stand 13. Dezember 2026) enthält keine Übergangsbestimmungen.

**Geltung:** §§ 5, 8 und 12 gelten in dieser Fassung seit 14. April 2018; für frühere Sachverhalte antwortet `aufnahme` nicht (`giltAb`). Die reinen Altersrechnungen (`aufnahmealterErfuellt`, `aufnahmealterEng`, `volljaehrig`) prüfen nur das Alter.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 8, 12 W-FWG | `minderjaehrige_brauchen_zustimmung`, `verurteilung_schlaegt_offen`, `aufnahme_monoton`

namespace AustrianLawLean.WrFwG.Mitglieder

open AustrianLawLean.Grundlagen

/-- Beginn der Geltung der modellierten Fassung (Wiener Feuerwehrgesetz §§ 5, 8 und 12, Fassung seit 14. April 2018). Für Sachverhalte davor antwortet das Modell nicht. -/
def giltAb : Datum := ⟨2018, 4, 14⟩
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 5 Abs 4: Aufnahme in eine Freiwillige Feuerwehr -/

/-- Eine Bewerberin oder ein Bewerber um die Aufnahme (§ 5 Abs 4). Tatsachen sind Pflichtfelder, die Wertungen haben die
    Voreinstellung `offen`. -/
structure Bewerber where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- „der ständige Wohnsitz in dem betreffenden Gebiet“. -/
  wohnsitzImGebiet : Bool
  /-- Eine nicht getilgte Verurteilung wegen eines Verbrechens oder wegen einer Übertretung des Diebstahls, der Veruntreuung, der
      Teilnahme daran oder des Betruges (§ 5 Abs 4 Satz 2). -/
  verurteilungNichtGetilgt : Bool
  /-- Die gesetzliche Vertretung hat zugestimmt (§ 5 Abs 4 Satz 3; nur für Minderjährige von Belang). -/
  zustimmungVertretung : Bool
  /-- „die körperliche und geistige Eignung für den Feuerwehrdienst“ (Wertung). -/
  eignung : Wertung := .offen
  /-- „ein guter Leumund“ (Wertung). -/
  leumund : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 5 Abs 4 Satz 1: „ein Mindestalter von 17 und ein Höchstalter von 50 Jahren“. **Lesart:** Das 17. Lebensjahr ist vollendet, das 51.
    noch nicht; wer am Stichtag 50 Jahre alt ist (bis zum Vortag des 51. Geburtstags), darf aufgenommen werden. -/
def aufnahmealterErfuellt (geburt stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag 17 && !Datum.vollendetAmAnfang geburt stichtag 51

/-- Die engere Lesart des Höchstalters: das 50. Lebensjahr ist noch nicht vollendet. -/
def aufnahmealterEng (geburt stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag 17 && !Datum.vollendetAmAnfang geburt stichtag 50

/-- Volljährig ist, wer das 18. Lebensjahr vollendet hat (§ 21 ABGB; hier nur als Eingabe für § 5 Abs 4 Satz 3 gelesen). -/
def volljaehrig (geburt stichtag : Datum) : Bool := Datum.vollendetAmAnfang geburt stichtag 18

/-- § 5 Abs 4 Satz 3: „Minderjährige dürfen nur mit Zustimmung der gesetzlichen Vertreterin bzw. des gesetzlichen Vertreters aufgenommen werden.“ -/
def zustimmungErfuellt (b : Bewerber) (stichtag : Datum) : Bool :=
  volljaehrig b.geburt stichtag || b.zustimmungVertretung

/-- § 5 Abs 4: Darf die Bewerberin oder der Bewerber am `stichtag` aufgenommen werden? Alle Voraussetzungen werden mit der
    Kleene-Verknüpfung `Wertung.und` verbunden: Ein feststehendes „nein“ (Alter, Wohnsitz, Verurteilung, fehlende Zustimmung)
    entscheidet, auch wenn Eignung oder Leumund noch offen sind. -/
def aufnahme (b : Bewerber) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then .offen else
  Wertung.und (Wertung.ofBool (aufnahmealterErfuellt b.geburt stichtag))
    (Wertung.und (Wertung.ofBool b.wohnsitzImGebiet)
      (Wertung.und (Wertung.ofBool !b.verurteilungNichtGetilgt)
        (Wertung.und (Wertung.ofBool (zustimmungErfuellt b stichtag))
          (Wertung.und b.eignung b.leumund))))

/-- Ausgewiesen (entfaltet die Definition): Das Alterfenster ist genau 17 vollendet und 51 nicht vollendet. -/
theorem aufnahmealter_fenster (geburt stichtag : Datum) :
    aufnahmealterErfuellt geburt stichtag = true ↔
      (Datum.vollendetAmAnfang geburt stichtag 17 = true ∧ Datum.vollendetAmAnfang geburt stichtag 51 = false) := by
  unfold aufnahmealterErfuellt
  cases Datum.vollendetAmAnfang geburt stichtag 17 <;> cases Datum.vollendetAmAnfang geburt stichtag 51 <;> simp

example := aufnahmealter_fenster ⟨1976, 3, 10⟩ ⟨2026, 3, 10⟩

/-- Beispiel (beide Seiten beider Grenzen): Geboren am 15. Juni 2009 ist man am 14. Juni 2026 noch nicht 17 und am 15. Juni 2026
    17; geboren am 10. März 1976 ist man am 9. März 2027 noch 50 und am 10. März 2027 schon 51. -/
theorem aufnahmealter_grenzen :
    aufnahmealterErfuellt ⟨2009, 6, 15⟩ ⟨2026, 6, 14⟩ = false ∧ aufnahmealterErfuellt ⟨2009, 6, 15⟩ ⟨2026, 6, 15⟩ = true ∧
    aufnahmealterErfuellt ⟨1976, 3, 10⟩ ⟨2027, 3, 9⟩ = true ∧ aufnahmealterErfuellt ⟨1976, 3, 10⟩ ⟨2027, 3, 10⟩ = false := by
  decide

/-- Lesart: Am 50. Geburtstag unterscheiden die beiden Lesarten des Höchstalters: Die weite lässt die Aufnahme zu, die enge nicht. -/
theorem hoechstalter_lesarten :
    aufnahmealterErfuellt ⟨1976, 3, 10⟩ ⟨2026, 3, 10⟩ = true ∧ aufnahmealterEng ⟨1976, 3, 10⟩ ⟨2026, 3, 10⟩ = false := by
  decide

/-- Hilfssatz: Ein feststehendes „nein“ links entscheidet die Kleene-Verknüpfung. -/
theorem und_nein_links (x : Wertung) : Wertung.und Wertung.nein x = Wertung.nein := by
  cases x <;> rfl

/-- Hilfssatz: Ein feststehendes „nein“ rechts entscheidet die Kleene-Verknüpfung. -/
theorem und_nein_rechts (x : Wertung) : Wertung.und x Wertung.nein = Wertung.nein := by
  cases x <;> rfl

/-- Befund: Wer das 18. Lebensjahr noch nicht vollendet hat (also auch mit 17, dem Mindestalter), darf nur mit Zustimmung der gesetzlichen Vertretung
    aufgenommen werden: ohne Zustimmung ist das Ergebnis „nein“, gleich wie Eignung und Leumund ausfallen. -/
theorem minderjaehrige_brauchen_zustimmung (b : Bewerber) (stichtag : Datum)
    (hg : Datum.lt stichtag giltAb = false) (h18 : Datum.vollendetAmAnfang b.geburt stichtag 18 = false)
    (hz : b.zustimmungVertretung = false) : aufnahme b stichtag = Wertung.nein := by
  have hz' : zustimmungErfuellt b stichtag = false := by
    simp [zustimmungErfuellt, volljaehrig, h18, hz]
  unfold aufnahme
  rw [hg, hz']
  simp only [Bool.false_eq_true, ite_false, Wertung.ofBool, und_nein_links, und_nein_rechts]

example := minderjaehrige_brauchen_zustimmung ⟨⟨2009, 7, 1⟩, true, false, false, .ja, .ja⟩ ⟨2026, 12, 13⟩ (by decide) (by decide) rfl

/-- Befund (feststehend schlägt offen): Eine nicht getilgte Verurteilung nach § 5 Abs 4 Satz 2 macht die Aufnahme zu „nein“, auch
    wenn Eignung und Leumund offen sind. -/
theorem verurteilung_schlaegt_offen (b : Bewerber) (stichtag : Datum) (hg : Datum.lt stichtag giltAb = false) (h : b.verurteilungNichtGetilgt = true) :
    aufnahme b stichtag = Wertung.nein := by
  unfold aufnahme
  rw [hg, h]
  simp only [Bool.false_eq_true, ite_false, Bool.not_true, Wertung.ofBool, und_nein_links, und_nein_rechts]

example := verurteilung_schlaegt_offen ⟨⟨2000, 1, 1⟩, true, true, true, .offen, .offen⟩ ⟨2026, 12, 13⟩ (by decide) rfl

/-- Befund: Die Aufnahme ist monoton in den beiden Wertungen: Wird eine offene Wertung entschieden, ändert sich ein schon
    bestimmtes Ergebnis nicht. -/
theorem aufnahme_monoton (b : Bewerber) (stichtag : Datum) (e l : Wertung) (he : Wertung.Verfeinert b.eignung e) (hl : Wertung.Verfeinert b.leumund l) :
    Wertung.Verfeinert (aufnahme b stichtag) (aufnahme { b with eignung := e, leumund := l } stichtag) := by
  unfold aufnahme
  split
  · exact Wertung.verfeinert_refl _
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono he hl))))

example := aufnahme_monoton ⟨⟨2000, 1, 1⟩, true, false, true, .offen, .offen⟩ ⟨2026, 12, 13⟩ .ja .ja (by decide) (by decide)

/-- Beispiel (alle Ausgänge): Eine geeignete Bewerberin mit gutem Leumund, geboren 1990, wird aufgenommen (`ja`); sind Eignung und
    Leumund offen, bleibt es `offen`; ein Bewerber ohne Wohnsitz im Gebiet ist `nein`. -/
theorem aufnahme_beispiele :
    aufnahme ⟨⟨1990, 5, 1⟩, true, false, false, .ja, .ja⟩ ⟨2026, 12, 13⟩ = Wertung.ja ∧
    aufnahme ⟨⟨1990, 5, 1⟩, true, false, false, .offen, .offen⟩ ⟨2026, 12, 13⟩ = Wertung.offen ∧
    aufnahme ⟨⟨1990, 5, 1⟩, false, false, false, .offen, .offen⟩ ⟨2026, 12, 13⟩ = Wertung.nein := by
  decide

/-- Beispiel (Minderjährigkeit): Eine Person, die am 13. Dezember 2026 17 Jahre alt ist (geboren am 1. Juli 2009), wird mit
    Zustimmung aufgenommen und ohne Zustimmung nicht. -/
theorem siebzehn_mit_und_ohne_zustimmung :
    aufnahme ⟨⟨2009, 7, 1⟩, true, false, true, .ja, .ja⟩ ⟨2026, 12, 13⟩ = Wertung.ja ∧
    aufnahme ⟨⟨2009, 7, 1⟩, true, false, false, .ja, .ja⟩ ⟨2026, 12, 13⟩ = Wertung.nein := by
  decide

/-! ## § 12 Abs 3 und 4: Austritt und Ausschluss -/

/-- § 12 Abs 3: Der Austritt „tritt vier Wochen nach Einlangen der Erklärung in Wirksamkeit“. **Lesart:** vier Wochen sind 28 Tage;
    der Austritt wirkt am Tag, der 28 Tage nach dem Einlangen liegt. -/
def austrittWirksam (einlangen : Datum) : Option Datum :=
  if Datum.lt einlangen giltAb then none else some (Datum.plusTage einlangen 28)

/-- Ausgewiesen (entfaltet die Definition): Der Austritt wirkt am selben Wochentag vier Wochen später. -/
theorem austritt_28_tage (einlangen wirksam : Datum) (h : austrittWirksam einlangen = some wirksam) :
    Datum.toTag wirksam = Datum.toTag einlangen + 28 := by
  unfold austrittWirksam at h
  split at h
  · cases h
  · cases h; exact Datum.toTag_plusTage einlangen 28

example := austritt_28_tage ⟨2026, 2, 2⟩ (Datum.plusTage ⟨2026, 2, 2⟩ 28) (by simp [austrittWirksam, Datum.lt, giltAb])

/-- Beispiel: Geht die Austrittserklärung am 5. Jänner 2026 ein, wirkt der Austritt am 2. Februar 2026; geht sie am 4. Februar 2026 ein,
    wirkt er am 4. März 2026 (kein Schaltjahr). -/
theorem austritt_beispiele :
    austrittWirksam ⟨2026, 1, 5⟩ = some ⟨2026, 2, 2⟩ ∧ austrittWirksam ⟨2026, 2, 4⟩ = some ⟨2026, 3, 4⟩ ∧ austrittWirksam ⟨2018, 4, 13⟩ = none := by
  unfold austrittWirksam
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- § 12 Abs 4: Der Ausschluss ist zu verfügen a) bei wiederholten groben Pflichtverletzungen (Wertung); b) bei Verlust des guten
    Leumundes (Wertung) sowie bei Verurteilung wegen eines Verbrechens oder wegen einer Übertretung des Diebstahls, der
    Veruntreuung, der Teilnahme daran oder des Betruges (Tatsache). Die Fälle lit a und lit b sind durch „oder“ verbunden
    (**Lesart:** jeder genügt; der Wortlaut ordnet den Ausschluss für jeden Fall an). -/
def ausschlussZuVerfuegen (wiederholteGrobePflichtverletzung leumundVerloren : Wertung) (verurteilt : Bool) : Wertung :=
  Wertung.oder wiederholteGrobePflichtverletzung (Wertung.oder (Wertung.ofBool verurteilt) leumundVerloren)

/-- Befund: Eine Verurteilung nach lit b zwingt zum Ausschluss, auch wenn die anderen Wertungen offen sind. -/
theorem ausschluss_bei_verurteilung (a l : Wertung) : ausschlussZuVerfuegen a l true = Wertung.ja := by
  cases a <;> cases l <;> decide

example := ausschluss_bei_verurteilung .offen .offen

/-- Beispiel (alle Ausgänge): ohne Verurteilung und mit beiden Wertungen verneint ist der Ausschluss nicht zu verfügen (`nein`), mit
    einer offenen Wertung `offen`, mit einer bejahten `ja`. -/
theorem ausschluss_beispiele :
    ausschlussZuVerfuegen .nein .nein false = Wertung.nein ∧ ausschlussZuVerfuegen .nein .offen false = Wertung.offen ∧
    ausschlussZuVerfuegen .ja .offen false = Wertung.ja := by
  decide

/-! ## § 8 Abs 2: Funktionsdauer -/

/-- § 8 Abs 2: Kommandantinnen, Kommandanten und deren Stellvertretungen sind „jeweils für fünf Jahre zu bestellen“. **Lesart:** Der letzte
    Tag der Funktion ist der Tag vor dem fünften Jahrestag der Bestellung (der Tag der Bestellung zählt mit). -/
def funktionLetzterTag (bestellung : Datum) : Option Datum :=
  if Datum.lt bestellung giltAb then none else some (Datum.vortag (Datum.plusJahre bestellung 5))

/-- Beispiel: Wer am 1. März 2026 bestellt wird, ist bis 28. Februar 2031 im Amt; wer am 29. Februar 2024 bestellt wird (Schaltjahr),
    bis 27. Februar 2029 (Klemmregel auf den 28. Februar 2029, davon der Vortag). -/
theorem funktion_beispiele :
    funktionLetzterTag ⟨2026, 3, 1⟩ = some ⟨2031, 2, 28⟩ ∧ funktionLetzterTag ⟨2024, 2, 29⟩ = some ⟨2029, 2, 27⟩ ∧ funktionLetzterTag ⟨2018, 4, 13⟩ = none := by
  unfold funktionLetzterTag
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- Geltungsbeginn 14. April 2018; Alter 17 und 50 innerhalb der Aufnahme. -/
theorem wien_mitglieder_grenztage :
    aufnahme ⟨⟨1990, 5, 1⟩, true, false, false, .ja, .ja⟩ ⟨2018, 4, 13⟩ = Wertung.offen ∧
    aufnahme ⟨⟨1990, 5, 1⟩, true, false, false, .ja, .ja⟩ ⟨2018, 4, 14⟩ = Wertung.ja ∧
    aufnahme ⟨⟨2009, 7, 1⟩, true, false, true, .ja, .ja⟩ ⟨2026, 6, 30⟩ = Wertung.nein ∧
    aufnahme ⟨⟨2009, 7, 1⟩, true, false, true, .ja, .ja⟩ ⟨2026, 7, 1⟩ = Wertung.ja ∧
    aufnahme ⟨⟨1976, 3, 10⟩, true, false, false, .ja, .ja⟩ ⟨2026, 3, 10⟩ = Wertung.ja ∧
    funktionLetzterTag ⟨2018, 4, 14⟩ = some ⟨2023, 4, 13⟩ := by
  unfold funktionLetzterTag
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Die engere Lesart (`aufnahmealterEng`): von 17 bis zum Tag vor dem 50. Geburtstag. -/
theorem hoechstalter_eng_grenzen :
    aufnahmealterEng ⟨2009, 6, 15⟩ ⟨2026, 6, 14⟩ = false ∧ aufnahmealterEng ⟨2009, 6, 15⟩ ⟨2026, 6, 15⟩ = true ∧
    aufnahmealterEng ⟨1976, 3, 10⟩ ⟨2026, 3, 9⟩ = true ∧ aufnahmealterEng ⟨1976, 3, 10⟩ ⟨2026, 3, 10⟩ = false := by
  decide

end AustrianLawLean.WrFwG.Mitglieder

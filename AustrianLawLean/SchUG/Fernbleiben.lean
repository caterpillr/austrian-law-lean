import AustrianLawLean.SchPflG.Schulpflicht

/-!
# Fernbleiben von der Schule nach dem SchUG (§ 45 SchUG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). Schulunterrichtsgesetz (Gesetzesnummer
10009600) § 45 (`NOR40245011`). Ab 1. September 2027 gilt eine schon kundgemachte neue Fassung
(`NOR40282000`): in Abs 6 kommt das freiwillige zehnte oder elfte Schuljahr dazu, in Abs 5 die Angabe
einer Rechtfertigung; hier ist nur die geltende modelliert.

Zitate:
* **§ 45 Abs 1 SchUG:** „Das Fernbleiben vom Unterricht ist nur zulässig: a) bei gerechtfertigter
  Verhinderung (Abs. 2 und 3), b) bei Erlaubnis zum Fernbleiben (Abs. 4), c) bei Befreiung von der
  Teilnahme an einzelnen Unterrichtsgegenständen (§ 11 Abs. 6).“
* **§ 45 Abs 2 SchUG:** „Eine gerechtfertigte Verhinderung ist insbesondere: Krankheit des Schülers; mit
  der Gefahr der Übertragung verbundene Krankheit von Hausangehörigen des Schülers; Krankheit der Eltern
  oder anderer Angehöriger, wenn sie vorübergehend der Hilfe des Schülers unbedingt bedürfen;
  außergewöhnliche Ereignisse im Leben des Schülers oder in der Familie des Schülers; Ungangbarkeit des
  Schulweges oder schlechte Witterung, wenn die Gesundheit des Schülers dadurch gefährdet ist; Dauer der
  Beschäftigungsverbote im Sinne der Bestimmungen über den Mutterschutz.“
* **§ 45 Abs 4 Satz 1 SchUG:** „Auf Ansuchen des Schülers kann für einzelne Stunden bis zu einem Tag der
  Klassenvorstand, darüber hinaus der Schulleiter (der Abteilungsvorstand) die Erlaubnis zum Fernbleiben
  aus wichtigen Gründen erteilen.“
* **§ 45 Abs 5 SchUG:** „Wenn ein Schüler einer mittleren oder höheren Schule länger als eine Woche oder
  fünf nicht zusammenhängende Schultage oder 30 Unterrichtsstunden im Unterrichtsjahr dem Unterricht
  fernbleibt, ohne das Fernbleiben zu rechtfertigen (Abs. 3) und auch auf schriftliche Aufforderung hin
  eine Mitteilung binnen einer Woche nicht eintrifft, so gilt der Schüler als vom Schulbesuch
  abgemeldet (§ 33 Abs. 2 lit. c). Die Wiederaufnahme des Schülers ist nur mit Bewilligung des
  Schulleiters zulässig, die nur dann zu erteilen ist, wenn das Fernbleiben nachträglich gerechtfertigt
  wird und die Unterlassung der Mitteilung an die Schule aus rücksichtswürdigen Gründen unterblieben
  ist.“
* **§ 45 Abs 6 SchUG:** „Für die der Schulpflicht unterliegenden Schüler sind anstelle der vorhergehenden
  Absätze § 9, § 22 Abs. 3 und § 23 des Schulpflichtgesetzes 1985 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Schulpflichtige und Nicht-Schulpflichtige sind verschieden gestellt
  (`laenger_als_eine_woche_unterschied`):** Für Schulpflichtige gilt § 9 SchPflG: Erlaubnis
  bis eine Woche durch den Schulleiter, darüber nur die Schulbehörde. Nach § 45 Abs 4 SchUG darf der
  Schulleiter „darüber hinaus“ ohne Obergrenze erlauben. Acht Schultage mit Erlaubnis des Schulleiters
  sind für eine 17-Jährige in der Oberstufe zulässig, für einen 12-Jährigen nicht.
* **Abmeldung kraft Gesetzes (`abgemeldet_beispiele`):** Wer nicht Schulpflichtiger an einer mittleren
  oder höheren Schule über die Grenze hinaus fehlt, nicht rechtfertigt und auch auf schriftliche
  Aufforderung binnen einer Woche nichts mitteilt, gilt als abgemeldet. Wer Schulpflichtiger ist, kann
  so nie abgemeldet werden (`schulpflichtige_nie_abgemeldet`).

**Annahmen:** (1) „Länger als“ bezieht sich im Modell auf alle drei Grenzen (mehr als eine Woche, mehr
als fünf nicht zusammenhängende Schultage, mehr als 30 Unterrichtsstunden); eine Woche sind fünf
Schultage. Der Satzbau lässt auch zu, dass bei fünf Schultagen oder 30 Stunden schon die Grenze
erreicht ist. (2) „Bis zu einem Tag“ sind höchstens ein Schultag.

## Nicht modelliert

* Die Benachrichtigung (Abs 3), das ärztliche Zeugnis, die Betreuungszeit (Abs 7), Ansuchen und
  Form der Erlaubnis, das „wichtige“ der Gründe (Entscheidung des Organs, Parameter) und die Befreiung
  nach § 11 Abs 6 (Parameter `befreit`).
* Beendigung des Schulbesuchs nach § 33 SchUG im Einzelnen und Wiederaufnahme (nur die
  Voraussetzungen werden geprüft; die Bewilligung ist Entscheidung des Schulleiters).
* § 22 Abs 3 und § 23 SchPflG (Berufsschulpflichtige, Verwaltungsübertretung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchUG.Fernbleiben

open AustrianLawLean.SchPflG.Schulpflicht (Organ)

/-- Verhinderungsgründe nach § 45 Abs 2 (nicht abschließend: „insbesondere“). -/
inductive Verhinderung where
  | krankheit
  | ansteckendeKrankheitHausangehoeriger
  /-- Krankheit der Eltern oder Angehöriger, wenn sie vorübergehend der Hilfe des Schülers
      unbedingt bedürfen. -/
  | krankheitAngehoerigerHilfe
  | aussergewoehnlichesEreignis
  | schulwegOderWitterung
  /-- Dauer der Beschäftigungsverbote nach dem Mutterschutz. -/
  | mutterschutz
  /-- Ein anderer Grund; ob er rechtfertigt, ist ein Parameter. -/
  | sonstiger (anerkannt : Bool)
  deriving DecidableEq, Repr

/-- § 45 Abs 2: Rechtfertigt der Grund das Fernbleiben? -/
def Verhinderung.rechtfertigt : Verhinderung → Bool
  | .sonstiger a => a
  | _ => true

/-- Ein Fernbleiben eines nicht schulpflichtigen Schülers. -/
structure Ausbleiben where
  /-- Dauer in Schultagen. -/
  schultage : Nat
  verhinderung : Option Verhinderung := none
  /-- Das Organ, das auf Ansuchen die Erlaubnis aus wichtigen Gründen erteilt hat (Abs 4). -/
  erlaubnis : Option Organ := none
  /-- Abs 1 lit c: Befreiung von einzelnen Unterrichtsgegenständen nach § 11 Abs 6. -/
  befreit : Bool := false
  deriving DecidableEq, Repr

/-- § 45 Abs 4: Bis zu einem Schultag der Klassenvorstand, darüber hinaus der Schulleiter (ohne
    Obergrenze). -/
def erforderlichesOrgan (schultage : Nat) : Organ :=
  if schultage ≤ 1 then .klassenvorstand else .schulleiter

/-- § 45 Abs 1: zulässig bei gerechtfertigter Verhinderung, bei Erlaubnis des dafür zuständigen
    Organs (mindestens so hoch wie erforderlich; die Schulbehörde ist hier nicht vorgesehen und gilt
    als höchstes Organ) oder bei Befreiung. -/
def zulaessig (f : Ausbleiben) : Bool :=
  (match f.verhinderung with
    | some v => v.rechtfertigt
    | none => false) ||
  (match f.erlaubnis with
    | some o => decide ((erforderlichesOrgan f.schultage).rang ≤ o.rang)
    | none => false) ||
  f.befreit

/-- Befund: Ohne Grund, Erlaubnis und Befreiung ist ein Fernbleiben nicht zulässig. -/
theorem ohne_grund_unzulaessig (f : Ausbleiben) (hv : f.verhinderung = none) (he : f.erlaubnis = none)
    (hb : f.befreit = false) : zulaessig f = false := by
  simp [zulaessig, hv, he, hb]

/-- Befund: Nach § 45 SchUG kann der Schulleiter beliebig lange erlauben, nach § 9 Abs 6 SchPflG
    für Schulpflichtige nur bis zu einer Woche. -/
theorem laenger_als_eine_woche_unterschied :
    zulaessig { schultage := 8, erlaubnis := some .schulleiter } = true ∧
    AustrianLawLean.SchPflG.Schulpflicht.zulaessig
      { schultage := 8, erlaubnis := some .schulleiter } = false ∧
    zulaessig { schultage := 3, erlaubnis := some .klassenvorstand } = false ∧
    zulaessig { schultage := 1, erlaubnis := some .klassenvorstand } = true ∧
    zulaessig { schultage := 4, verhinderung := some .krankheit } = true ∧
    zulaessig { schultage := 4, verhinderung := some (.sonstiger false) } = false ∧
    zulaessig { schultage := 4, befreit := true } = true := by
  decide

/-! ## Abmeldung kraft Gesetzes (Abs 5) -/

/-- Das ungerechtfertigte Fernbleiben eines Schülers. -/
structure Fehlzeit where
  /-- Zusammenhängend ungerechtfertigt fehlende Schultage. -/
  zusammenhaengend : Nat
  /-- Nicht zusammenhängende ungerechtfertigt fehlende Schultage im Unterrichtsjahr. -/
  nichtZusammenhaengend : Nat := 0
  /-- Ungerechtfertigt versäumte Unterrichtsstunden im Unterrichtsjahr. -/
  stunden : Nat := 0
  /-- Das Fernbleiben wurde gerechtfertigt (Abs 3). -/
  gerechtfertigt : Bool := false
  /-- Es erging eine schriftliche Aufforderung an den Schüler. -/
  aufforderung : Bool := true
  /-- Binnen einer Woche nach der Aufforderung ist eine Mitteilung eingetroffen. -/
  mitteilungBinnenWoche : Bool := false
  deriving DecidableEq, Repr

/-- Ist die Grenze des Abs 5 überschritten (Annahme: „länger als“ für alle drei)? -/
def grenzeUeberschritten (f : Fehlzeit) : Bool :=
  decide (5 < f.zusammenhaengend) || decide (5 < f.nichtZusammenhaengend) || decide (30 < f.stunden)

/-- § 45 Abs 5 Satz 1 mit Abs 6: Ein Schüler einer mittleren oder höheren Schule, der nicht
    schulpflichtig ist, gilt als abgemeldet. -/
def abgemeldet (schulpflichtig mittlereOderHoehere : Bool) (f : Fehlzeit) : Bool :=
  !schulpflichtig && mittlereOderHoehere && grenzeUeberschritten f && !f.gerechtfertigt &&
    f.aufforderung && !f.mitteilungBinnenWoche

/-- Befund (Abs 6): Schulpflichtige werden nach § 45 Abs 5 nie als abgemeldet betrachtet. -/
theorem schulpflichtige_nie_abgemeldet (m : Bool) (f : Fehlzeit) : abgemeldet true m f = false := by
  simp [abgemeldet]

/-- Befund: Eine Rechtfertigung oder eine rechtzeitige Mitteilung verhindert die Abmeldung, jede für
    sich allein. -/
theorem mitteilung_verhindert_abmeldung (s m : Bool) (f : Fehlzeit)
    (h : f.gerechtfertigt = true ∨ f.mitteilungBinnenWoche = true) :
    abgemeldet s m f = false := by
  rcases h with h | h <;> simp [abgemeldet, h]

/-- § 45 Abs 5 Satz 2: Voraussetzungen für die Wiederaufnahme: Das Fernbleiben wird nachträglich
    gerechtfertigt und die Unterlassung der Mitteilung beruht auf rücksichtswürdigen Gründen. Die
    Bewilligung selbst erteilt der Schulleiter. -/
def wiederaufnahmeVoraussetzungen (nachtraeglichGerechtfertigt ruecksichtswuerdig : Bool) : Bool :=
  nachtraeglichGerechtfertigt && ruecksichtswuerdig

theorem abgemeldet_beispiele :
    abgemeldet false true { zusammenhaengend := 6 } = true ∧
    abgemeldet false true { zusammenhaengend := 5 } = false ∧
    abgemeldet false true { zusammenhaengend := 1, nichtZusammenhaengend := 6 } = true ∧
    abgemeldet false true { zusammenhaengend := 1, stunden := 31 } = true ∧
    abgemeldet false true { zusammenhaengend := 6, gerechtfertigt := true } = false ∧
    abgemeldet false true { zusammenhaengend := 6, aufforderung := false } = false ∧
    abgemeldet false true { zusammenhaengend := 6, mitteilungBinnenWoche := true } = false ∧
    abgemeldet false false { zusammenhaengend := 6 } = false ∧
    abgemeldet true true { zusammenhaengend := 6 } = false ∧
    wiederaufnahmeVoraussetzungen true true = true ∧
    wiederaufnahmeVoraussetzungen true false = false := by
  decide

end AustrianLawLean.SchUG.Fernbleiben

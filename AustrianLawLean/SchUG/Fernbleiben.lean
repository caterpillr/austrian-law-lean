import AustrianLawLean.SchPflG.Schulpflicht

/-!
# Fernbleiben von der Schule nach dem SchUG (§ 45 SchUG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026 (CC BY 4.0). Schulunterrichtsgesetz (Gesetzesnummer
10009600) § 45 (`NOR40245011`). Ab 1. September 2027 gilt eine schon kundgemachte neue Fassung (`NOR40282000`,
BGBl. I Nr. 105/2026, Art. 1 Z 15; Inkrafttreten § 82 Abs 31 Z 3, `NOR40282004`). Sie ändert nur Abs 5 Satz 1 (Abs 1
bis 4, 6 und 7 sind wörtlich gleich) und ist als `Fassung.ab2027` neben der geltenden (`Fassung.bis2027`) modelliert;
das Datum entscheidet `fassungAm`, der Vergleich steht in `Aenderungen.lean` (Änderungstest 19).

Neue Fassung ab 1. September 2027 (`NOR40282000`): **§ 45 Abs 5 Satz 1 SchUG:** „Wenn ein Schüler einer mittleren oder
höheren Schule oder in einem freiwilligen zehnten oder elften Schuljahr an einer allgemeinbildenden Pflichtschule gemäß
§ 32 Abs. 2a und 2b länger als eine Woche oder fünf nicht zusammenhängende Schultage oder 30 Unterrichtsstunden im
Unterrichtsjahr dem Unterricht fernbleibt, ohne das Fernbleiben zu rechtfertigen (Abs. 3) und auch auf schriftliche
Aufforderung hin eine Mitteilung unter Angabe einer Rechtfertigung für das Fernbleiben binnen einer Woche nicht eintrifft,
so gilt der Schüler als vom Schulbesuch abgemeldet (§ 33 Abs. 2 lit. c).“ Satz 2 (Wiederaufnahme) ist unverändert.
Inkrafttreten, § 82 Abs 31 Z 3 SchUG (`NOR40282004`, BGBl. I Nr. 105/2026): „§ 18 Abs. 1 und 4, § 20 Abs. 2, § 23b Abs. 7,
§ 37 Abs. 1, § 38 Abs. 6, § 40 Abs. 1, § 45 Abs. 5, § 70a Abs. 1, 2 und 3 sowie § 71 Abs. 7a treten mit 1. September 2027
in Kraft.“ Eine Übergangsbestimmung für Abs 5 gibt es nicht.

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

* **Die neue Fassung ist nie milder (`ab2027_nie_milder`):** Ab 1. September 2027 erfasst Abs 5 auch Schüler im freiwilligen
  zehnten oder elften Schuljahr an einer allgemeinbildenden Pflichtschule, und eine Mitteilung hindert die Abmeldung nur noch,
  wenn sie eine Rechtfertigung angibt. Wer nach der geltenden Fassung als abgemeldet gilt, gilt es auch nach der neuen;
  umgekehrt nicht (Beispiele in `Aenderungen.lean`, Änderungstest 19).

**Annahmen:** (1) „Länger als“ bezieht sich im Modell auf alle drei Grenzen (mehr als eine Woche, mehr
als fünf nicht zusammenhängende Schultage, mehr als 30 Unterrichtsstunden); eine Woche sind fünf
Schultage. Der Satzbau lässt auch zu, dass bei fünf Schultagen oder 30 Stunden schon die Grenze
erreicht ist. (2) „Bis zu einem Tag“ sind höchstens ein Schultag. (3) Für die Fassung maßgeblich ist der Tag, an dem die Wochenfrist
für die Mitteilung abläuft und die Abmeldung eintritt (`abgemeldetAm`); das Gesetz sagt das nicht ausdrücklich, und eine
Übergangsbestimmung fehlt. Ein Fernbleiben, das vor dem 1. September 2027 begann, kann also nach der neuen Fassung
beurteilt werden, wenn die Frist erst danach abläuft. (4) „Unter Angabe einer Rechtfertigung“ heißt im Modell, dass die
Mitteilung eine Rechtfertigung nennt (`mitteilungMitRechtfertigung`); ob sie stichhaltig ist, entscheidet Abs 3
(`gerechtfertigt`), nicht die Mitteilung.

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
open AustrianLawLean.Grundlagen (Datum)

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
  /-- Die Mitteilung gibt eine Rechtfertigung für das Fernbleiben an. Nur in der Fassung ab 1. September 2027
      (`Fassung.ab2027`) von Bedeutung: „eine Mitteilung unter Angabe einer Rechtfertigung für das Fernbleiben“. -/
  mitteilungMitRechtfertigung : Bool := false
  deriving DecidableEq, Repr

/-- Ist die Grenze des Abs 5 überschritten (Annahme: „länger als“ für alle drei)? -/
def grenzeUeberschritten (f : Fehlzeit) : Bool :=
  decide (5 < f.zusammenhaengend) || decide (5 < f.nichtZusammenhaengend) || decide (30 < f.stunden)

/-- Die Fassungen des § 45 Abs 5 Satz 1. -/
inductive Fassung where
  /-- Bis 31. August 2027 (`NOR40245011`): mittlere und höhere Schulen; die Mitteilung genügt, auch ohne Angabe einer
      Rechtfertigung. -/
  | bis2027
  /-- Ab 1. September 2027 (`NOR40282000`, BGBl. I Nr. 105/2026, § 82 Abs 31 Z 3): zusätzlich das freiwillige zehnte oder elfte
      Schuljahr an einer allgemeinbildenden Pflichtschule (§ 32 Abs 2a und 2b); die Mitteilung muss eine Rechtfertigung angeben. -/
  | ab2027
  deriving DecidableEq, Repr

/-- Welche Fassung gilt am Tag `d`? Die neue ab 1. September 2027 (§ 82 Abs 31 Z 3); eine Übergangsbestimmung gibt es nicht. -/
def fassungAm (d : Datum) : Fassung :=
  if Datum.lt d ⟨2027, 9, 1⟩ then .bis2027 else .ab2027

/-- Erfasst Abs 5 Satz 1 die Schulform? Bis 31. August 2027 nur die mittlere oder höhere Schule; ab 1. September 2027 auch das
    freiwillige zehnte oder elfte Schuljahr an einer allgemeinbildenden Pflichtschule. -/
def schulformErfasst (fa : Fassung) (mittlereOderHoehere freiwilligesSchuljahr : Bool) : Bool :=
  match fa with
  | .bis2027 => mittlereOderHoehere
  | .ab2027 => mittlereOderHoehere || freiwilligesSchuljahr

/-- Ist die Mitteilung im Sinne des Abs 5 Satz 1 eingetroffen? Bis 31. August 2027 jede Mitteilung binnen einer Woche, ab
    1. September 2027 nur eine, die eine Rechtfertigung angibt. -/
def mitteilungEingetroffen (fa : Fassung) (f : Fehlzeit) : Bool :=
  match fa with
  | .bis2027 => f.mitteilungBinnenWoche
  | .ab2027 => f.mitteilungBinnenWoche && f.mitteilungMitRechtfertigung

/-- § 45 Abs 5 Satz 1 mit Abs 6 in der Fassung `fa`: Ein Schüler, der nicht schulpflichtig ist und eine erfasste Schulform
    besucht, gilt als abgemeldet. `mittlereOderHoehere`: mittlere oder höhere Schule; `freiwilligesSchuljahr`: freiwilliges
    zehntes oder elftes Schuljahr an einer allgemeinbildenden Pflichtschule (§ 32 Abs 2a und 2b; nicht schulpflichtig, Abs 6). -/
def abgemeldetFassung (fa : Fassung) (schulpflichtig mittlereOderHoehere freiwilligesSchuljahr : Bool)
    (f : Fehlzeit) : Bool :=
  !schulpflichtig && schulformErfasst fa mittlereOderHoehere freiwilligesSchuljahr && grenzeUeberschritten f &&
    !f.gerechtfertigt && f.aufforderung && !mitteilungEingetroffen fa f

/-- § 45 Abs 5 Satz 1 mit Abs 6 in der geltenden Fassung bis 31. August 2027: Ein Schüler einer mittleren oder höheren
    Schule, der nicht schulpflichtig ist, gilt als abgemeldet. -/
def abgemeldet (schulpflichtig mittlereOderHoehere : Bool) (f : Fehlzeit) : Bool :=
  abgemeldetFassung .bis2027 schulpflichtig mittlereOderHoehere false f

/-- Die Abmeldung nach der Fassung, die am Tag `d` gilt (der Tag, an dem die Wochenfrist für die Mitteilung abläuft). -/
def abgemeldetAm (d : Datum) (schulpflichtig mittlereOderHoehere freiwilligesSchuljahr : Bool) (f : Fehlzeit) : Bool :=
  abgemeldetFassung (fassungAm d) schulpflichtig mittlereOderHoehere freiwilligesSchuljahr f

/-- Befund (Abs 6): Schulpflichtige werden nach § 45 Abs 5 nie als abgemeldet betrachtet, in keiner Fassung. -/
theorem schulpflichtige_nie_abgemeldet_fassung (fa : Fassung) (m v : Bool) (f : Fehlzeit) :
    abgemeldetFassung fa true m v f = false := by
  simp [abgemeldetFassung]

/-- Befund (Abs 6): Schulpflichtige werden nach § 45 Abs 5 nie als abgemeldet betrachtet. -/
theorem schulpflichtige_nie_abgemeldet (m : Bool) (f : Fehlzeit) : abgemeldet true m f = false := by
  simp [abgemeldet, abgemeldetFassung]

/-- Befund: Nach der geltenden Fassung verhindert eine Rechtfertigung oder eine rechtzeitige Mitteilung die Abmeldung, jede
    für sich allein. -/
theorem mitteilung_verhindert_abmeldung (s m : Bool) (f : Fehlzeit)
    (h : f.gerechtfertigt = true ∨ f.mitteilungBinnenWoche = true) :
    abgemeldet s m f = false := by
  rcases h with h | h <;> simp [abgemeldet, abgemeldetFassung, mitteilungEingetroffen, h]

/-- Befund: Ab 1. September 2027 verhindert die Rechtfertigung (Abs 3) die Abmeldung wie bisher; eine Mitteilung dagegen nur,
    wenn sie eine Rechtfertigung angibt. -/
theorem ab2027_mitteilung_nur_mit_rechtfertigung (s m v : Bool) (f : Fehlzeit)
    (h : f.gerechtfertigt = true ∨ (f.mitteilungBinnenWoche = true ∧ f.mitteilungMitRechtfertigung = true)) :
    abgemeldetFassung .ab2027 s m v f = false := by
  rcases h with h | ⟨h1, h2⟩
  · simp [abgemeldetFassung, h]
  · simp [abgemeldetFassung, mitteilungEingetroffen, h1, h2]

/-- Befund: Die neue Fassung ist nie milder: Wer nach der Fassung bis 31. August 2027 als abgemeldet gilt, gilt es bei
    gleichem Sachverhalt auch nach der Fassung ab 1. September 2027. Umgekehrt nicht (Änderungstest 19). -/
theorem ab2027_nie_milder (s m : Bool) (f : Fehlzeit) (h : abgemeldet s m f = true) :
    abgemeldetFassung .ab2027 s m false f = true := by
  simp only [abgemeldet, abgemeldetFassung, schulformErfasst, mitteilungEingetroffen, Bool.and_eq_true,
    Bool.not_eq_true'] at h ⊢
  simp [h]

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

/-- Beispiele zur Fassung ab 1. September 2027 (alle Ausgänge): Eine Mitteilung ohne Rechtfertigung hindert die Abmeldung bis
    31. August 2027, danach nicht mehr; mit Rechtfertigung nie. Das freiwillige zehnte oder elfte Schuljahr an einer
    allgemeinbildenden Pflichtschule ist erst ab 1. September 2027 erfasst; Schulpflichtige nie. -/
theorem abgemeldet_ab2027_beispiele :
    fassungAm ⟨2027, 8, 31⟩ = .bis2027 ∧ fassungAm ⟨2027, 9, 1⟩ = .ab2027 ∧
    abgemeldetAm ⟨2027, 8, 31⟩ false true false { zusammenhaengend := 6, mitteilungBinnenWoche := true } = false ∧
    abgemeldetAm ⟨2027, 9, 1⟩ false true false { zusammenhaengend := 6, mitteilungBinnenWoche := true } = true ∧
    abgemeldetAm ⟨2027, 9, 1⟩ false true false
      { zusammenhaengend := 6, mitteilungBinnenWoche := true, mitteilungMitRechtfertigung := true } = false ∧
    abgemeldetAm ⟨2027, 8, 31⟩ false false true { zusammenhaengend := 6 } = false ∧
    abgemeldetAm ⟨2027, 9, 1⟩ false false true { zusammenhaengend := 6 } = true ∧
    abgemeldetAm ⟨2027, 9, 1⟩ false false true { zusammenhaengend := 5 } = false ∧
    abgemeldetAm ⟨2027, 9, 1⟩ true false true { zusammenhaengend := 6 } = false ∧
    abgemeldetAm ⟨2027, 9, 1⟩ false false false { zusammenhaengend := 6 } = false := by
  decide

end AustrianLawLean.SchUG.Fernbleiben

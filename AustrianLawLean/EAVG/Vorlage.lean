import AustrianLawLean.EAVG.Uebergang
import AustrianLawLean.EAVG.Anwendung

/-!
# Energieausweis: Vorlage, Alter und Aushändigung (§ 4 EAVG 2012, § 10 Abs 2, § 10a Abs 2 EAVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Energieausweis-Vorlage-Gesetz 2012 (EAVG 2012):
§ 4 (`NOR40278045`, in Kraft ab 1. Juli 2026; abgelöste Stammfassung `NOR40138533`), § 10 (`NOR40138539`), § 10a
(`NOR40278049`), § 7 Abs 1 (`NOR40138536`, nur für den Wortlaut „nicht bis spätestens zur Abgabe“). Dazu §§ 902 und 903 ABGB (`NOR12018626`, `NOR12018627`) für die Frist von 14 Tagen. Eine kundgemachte
spätere Fassung gibt es nicht; beide Fassungen des § 4 sind modelliert (`Uebergang.Fassung`).

Zitate:
* **§ 4 Abs 1 EAVG (Fassung 2026):** „Beim Verkauf eines Gebäudes hat der Verkäufer dem Käufer, bei der In-Bestand-Gabe
  eines Gebäudes der Bestandgeber dem Bestandnehmer rechtzeitig vor Abgabe der Vertragserklärung des Käufers oder
  Bestandnehmers einen zu diesem Zeitpunkt höchstens zehn Jahre alten Energieausweis vorzulegen und ihm diesen binnen 14
  Tagen nach Vertragsabschluss auszuhändigen. Auf Verlangen des Käufers oder Bestandnehmers ist der Energieausweis auf
  Papier, etwa als Ausdruck, vorzulegen und auszuhändigen.“
* **§ 4 Abs 1 EAVG (Stammfassung, abgelöst):** „[…] einen zu diesem Zeitpunkt höchstens zehn Jahre alten Energieausweis
  vorzulegen und ihm diesen oder eine vollständige Kopie desselben binnen 14 Tagen nach Vertragsabschluss
  auszuhändigen.“
* **§ 4 Abs 2 EAVG:** „Wird nur ein Nutzungsobjekt verkauft oder in Bestand gegeben, so kann der Verkäufer oder Bestandgeber
  die Verpflichtung nach Abs. 1 durch Vorlage und Aushändigung eines Ausweises entweder über die Gesamtenergieeffizienz
  dieses Nutzungsobjekts oder über die Gesamtenergieeffizienz eines vergleichbaren Nutzungsobjekts im selben Gebäude oder
  über die Gesamtenergieeffizienz des gesamten Gebäudes erfüllen.“
* **§ 4 Abs 3 EAVG:** „Wird ein Einfamilienhaus verkauft oder in Bestand gegeben, so kann der Verkäufer oder Bestandgeber
  die Verpflichtung nach Abs. 1 durch Vorlage und Aushändigung eines Ausweises entweder über die Gesamtenergieeffizienz
  dieses Hauses oder über die Gesamtenergieeffizienz eines vergleichbaren Gebäudes von ähnlicher Gestaltung, Größe und
  Energieeffizienz erfüllen. Eine derartige Verwendung eines für ein vergleichbares Gebäude erstellten Energieausweises
  setzt allerdings voraus, dass der Ausweisersteller die Ähnlichkeit der Gebäude hinsichtlich ihrer Gestaltung, Größe,
  Energieeffizienz, Lage und ihres Standortklimas bestätigt.“
* **§ 10a Abs 2 Satz 5 EAVG:** „Sofern Energieausweise nicht in digitaler Form vorliegen, kann dem Käufer oder
  Bestandnehmer bei Erfüllung der Verpflichtung nach § 4 Abs. 1 eine vollständige Kopie ausgehändigt werden.“
* **§ 902 Abs 1 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu
  berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem
  der Fristenlauf beginnt.“
* **§ 903 Satz 3 ABGB:** „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen
  Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der
  nächstfolgende Werktag.“
Die Zitate aus § 10 und § 10a Abs 2 (Gültigkeit von zehn Jahren ab Erstellung) stehen in `EAVG.Uebergang`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAVG 2012 §4"` (Justiz und Verwaltungsgerichtshof), `"EAVG §4"`, `"EAVG 2006 §4"`: je 0 Treffer.
Zur Frage, zu welchem Zeitpunkt der Ausweis „höchstens zehn Jahre alt“ sein muss („zu diesem Zeitpunkt“), liegt keine
Entscheidung vor.

## Befunde

* **Zehn Jahre sind genau zehn Jahre (`zehn_jahre_grenze`):** Ein am 9. Dezember 2016 ausgestellter Ausweis ist am
  9. Dezember 2026 noch „höchstens zehn Jahre alt“, am 10. Dezember 2026 nicht mehr. Ein Ausweis vom 29. Februar 2016 ist
  bis 28. Februar 2026 gültig (die Klemmregel `Datum.plusJahre`). Das folgt der Zählung des Lebensalters (`Lebensalter`), ist
  aber Modellannahme.
* **Ein zu alter Ausweis erfüllt die Vorlagepflicht nie (`zu_alt_nie_erfuellt`):** Liegt der Ausweis bei der Vorlage mehr
  als zehn Jahre zurück, ist das Ergebnis immer `verletzt`, gleich wie alles andere liegt; ein fehlender Ausweis ebenso
  (`kein_ausweis_verletzt`).
* **Wer zu spät vorlegt, verletzt § 4 (`spaete_vorlage_verletzt`):** Die Vorlage nach dem Tag der Vertragserklärung erfüllt die
  Pflicht nicht (§ 4 Abs 1: „rechtzeitig vor Abgabe“; § 7 Abs 1: „nicht bis spätestens zur Abgabe“). Am **selben Tag**
  sagt das Gesetz es nicht, hier gibt das Modell `offen` zurück, nicht „erfüllt“.
* **Die 14 Tage laufen nach dem Vertragsabschluss und enden notfalls am Werktag danach (`aushaendigungsende_beispiele`,
  `verschiebe_nie_frueher`):** Ein Vertrag am 24. November 2026 verlangt die Aushändigung bis 8. Dezember 2026; weil der
  8. Dezember ein Feiertag ist, endet die Frist (§ 903 ABGB) erst am Mittwoch, 9. Dezember 2026. Ohne Feiertag und Sonntag
  bleibt es beim 14. Tag (`ende_ohne_feiertag`).
* **Die Erleichterungen des Abs 2 und 3 sind nicht gleich (`bezug_beispiele`):** Für ein Nutzungsobjekt genügt auch der
  Ausweis eines vergleichbaren Nutzungsobjekts im selben Gebäude **ohne** Bestätigung; bei einem Einfamilienhaus genügt der
  Ausweis eines vergleichbaren Gebäudes nur, wenn der Ausweisersteller die Ähnlichkeit bestätigt hat. Für ein Gebäude, das
  kein Einfamilienhaus ist, gibt es keine Erleichterung.
* **Papier auf Verlangen (`form_beispiele`):** Seit 1. Juli 2026 verlangt der Käufer oder Bestandnehmer den Ausweis auf Papier;
  die vollständige Kopie ist (nur) bei einem Ausweis zulässig, der nicht digital vorliegt (§ 10a Abs 2 Satz 5).

**Annahmen:** Das Alter wird am Tag der Vorlage gemessen (die Stelle „zu diesem Zeitpunkt“ kann auch den Tag der
Vertragserklärung meinen). Liegt der Ausweis am Tag der Vorlage noch im zehnten Jahr, am Tag der Vertragserklärung aber
darüber, gibt das Modell `offen` (`Offen.alterZwischenVorlageUndErklaerung`). Die Frist von 14 Tagen rechnet nach § 902 Abs 1 ABGB
(Tag des Vertragsabschlusses nicht mitgezählt) und verschiebt ein Fristende auf Sonntag oder Feiertag nach § 903 Satz 3
ABGB (die Aushändigung ist eine „Leistung“); ein Samstag verschiebt nicht. Die Aushändigungspflicht des § 4 Abs 1 ist eine Leistung des
Verkäufers an den Käufer, § 903 Satz 3 ABGB gilt dafür unmittelbar. Für die Verwaltungsübertretung des § 9 Abs 2 Z 2 EAVG (Aushändigung
unterlassen) ist die Verschiebung **Lesart**: Nach OGH RS0117587 (1 Ob 9/03k; 10 ObS 90/20p; 10 ObS 184/21p; ECLI:AT:OGH0002:2003:RS0117587) ist „der
Ablauf einer materiell-rechtlichen Frist des Verwaltungsrechts […] an sich in analoger Anwendung der §§ 902f ABGB zu ermitteln, soweit es an
spezifischen verwaltungsrechtlichen Regeln mangelt“; eine Entscheidung speziell zur Strafbarkeit nach § 9 Abs 2 Z 2 gibt es nicht. Die Feiertage
liefert der Aufrufer. Der
„Vertragsabschluss“ ist der Tag, an dem der Vertrag zustande kommt.

## Nicht modelliert

* Ob die Vorlage „rechtzeitig“ vor der Vertragserklärung liegt, wenn sie am Vortag erfolgt (der Begriff ist eine Wertung; das
  Modell verlangt nur, dass sie nicht nach dem Tag der Erklärung liegt).
* Uhrzeiten, Zustellung und Zugang der Aushändigung; die Form der elektronischen Übermittlung.
* Der Inhalt des Energieausweises und seine Ausstellung (Kennwerte Heizwärmebedarf, Endenergiebedarf, Gesamtenergieeffizienz-
  Faktor und Klassen): sie stehen nicht im EAVG, sondern in den Bauvorschriften der Länder und der Richtlinie 2024/1275 und
  der OIB-Richtlinie 6; hier nur als Angaben in der Anzeige (`EAVG.Anzeige`).
* Die Ausnahmen des § 5 (`EAVG.Anwendung`), die Rechtsfolgen (`EAVG.Rechtsfolge`) und die Strafen (`EAVG.Strafe`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAVG.Vorlage

open Grundlagen
open Uebergang

/-- Worüber der Ausweis erstellt ist (§ 4 Abs 2 und 3 EAVG). -/
inductive Bezug where
  /-- Über das verkaufte oder in Bestand gegebene Gebäude, Nutzungsobjekt oder Haus selbst. -/
  | dasObjekt
  /-- Über ein vergleichbares Nutzungsobjekt im selben Gebäude (Abs 2). -/
  | vergleichbaresNutzungsobjektImGebaeude
  /-- Über das gesamte Gebäude, in dem das Nutzungsobjekt liegt (Abs 2). -/
  | gesamtesGebaeude
  /-- Über ein vergleichbares Gebäude von ähnlicher Gestaltung, Größe und Energieeffizienz (Abs 3). -/
  | vergleichbaresGebaeude
  deriving DecidableEq, Repr

/-- Was verkauft oder in Bestand gegeben wird (§ 4 Abs 1 bis 3 EAVG). -/
inductive Gegenstand where
  /-- Ein Gebäude (Abs 1), das kein Einfamilienhaus ist. -/
  | gebaeude
  /-- Nur ein Nutzungsobjekt (Abs 2). -/
  | nutzungsobjekt
  /-- Ein Einfamilienhaus (Abs 3). -/
  | einfamilienhaus
  deriving DecidableEq, Repr

/-- Genügt der Ausweis mit dem gegebenen Bezug nach § 4 Abs 1 bis 3 EAVG für den Gegenstand? Bei einem Einfamilienhaus ist
    der Ausweis eines vergleichbaren Gebäudes nur mit Bestätigung der Ähnlichkeit durch den Ausweisersteller verwendbar
    (Abs 3 Satz 2); für das vergleichbare Nutzungsobjekt im selben Gebäude verlangt Abs 2 keine Bestätigung. -/
def bezugGenuegt : Gegenstand → Bezug → Bool → Bool
  | .gebaeude, .dasObjekt, _ => true
  | .gebaeude, _, _ => false
  | .nutzungsobjekt, .dasObjekt, _ => true
  | .nutzungsobjekt, .vergleichbaresNutzungsobjektImGebaeude, _ => true
  | .nutzungsobjekt, .gesamtesGebaeude, _ => true
  | .nutzungsobjekt, .vergleichbaresGebaeude, _ => false
  | .einfamilienhaus, .dasObjekt, _ => true
  | .einfamilienhaus, .vergleichbaresGebaeude, bestaetigt => bestaetigt
  | .einfamilienhaus, _, _ => false

/-- Ein Energieausweis, soweit § 4 EAVG an ihn anknüpft. -/
structure Ausweis where
  /-- Tag der Ausstellung („Erstellung“). -/
  ausgestellt : Datum
  /-- Richtlinie, im Einklang mit der er erstellt wurde. -/
  herkunft : Herkunft
  /-- Worüber er erstellt ist. -/
  bezug : Bezug := .dasObjekt
  /-- Der Ausweisersteller hat die Ähnlichkeit der Gebäude bestätigt (Abs 3 Satz 2). -/
  aehnlichkeitBestaetigt : Bool := false
  deriving DecidableEq, Repr

/-- Die Vorlage: welcher Ausweis wurde an welchem Tag vorgelegt. -/
structure Vorgelegt where
  /-- Der vorgelegte Ausweis. -/
  ausweis : Ausweis
  /-- Tag der Vorlage. -/
  am : Datum
  deriving DecidableEq, Repr

/-- „Höchstens zehn Jahre alt“ am Tag `vorlage` (§ 4 Abs 1; § 10 Abs 2, § 10a Abs 2: Gültigkeit „für eine Dauer von zehn
    Jahren ab ihrer Erstellung“): Der Ausweis ist am zehnten Jahrestag der Ausstellung noch zehn Jahre alt, am Tag danach
    älter. Fehlt der Jahrestag im Monat (29. Februar), gilt der letzte Tag des Monats (§ 902 Abs 2 ABGB, `Datum.plusJahre`). -/
def hoechstensZehnJahreAlt (ausgestellt vorlage : Datum) : Bool :=
  Datum.le vorlage (Datum.plusJahre ausgestellt 10)

/-- Mängel der Vorlage nach § 4 Abs 1 bis 3 EAVG. -/
inductive Mangel where
  /-- Es wurde kein Ausweis vorgelegt. -/
  | nichtVorgelegt
  /-- Der Ausweis war am Tag der Vorlage älter als zehn Jahre. -/
  | zuAlt
  /-- Der Ausweis wurde erst nach dem Tag der Vertragserklärung vorgelegt. -/
  | nachDerVertragserklaerung
  /-- Der Ausweis bezieht sich auf einen Gegenstand, der nach Abs 1 bis 3 nicht genügt. -/
  | bezugGenuegtNicht
  deriving DecidableEq, Repr

/-- Fälle, in denen Gesetz und Modell die Frage nicht entscheiden. -/
inductive Offen where
  /-- Vorlage am Tag der Vertragserklärung („rechtzeitig vor“ gegen „bis spätestens zur“; Uhrzeit unbekannt). -/
  | vorlageAmTagDerErklaerung
  /-- Alter am Tag der Vorlage noch im Rahmen, am Tag der Vertragserklärung nicht mehr („zu diesem Zeitpunkt“). -/
  | alterZwischenVorlageUndErklaerung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Vorlagepflicht (§ 4 Abs 1 bis 3). -/
inductive Vorlageergebnis where
  /-- Alle Anforderungen sind erfüllt. -/
  | erfuellt
  /-- Diese Mängel liegen vor. -/
  | verletzt (maengel : List Mangel)
  /-- Das Gesetz entscheidet nicht; das Modell auch nicht. -/
  | offen (gruende : List Offen)
  deriving DecidableEq, Repr

/-- Die Mängel der Vorlage für den `gegenstand` und die Vertragserklärung am Tag `erklaerung`
    (§ 4 Abs 1 bis 3 EAVG). Kein Ausweis vorgelegt: `[nichtVorgelegt]`. -/
def maengel (g : Gegenstand) (erklaerung : Datum) : Option Vorgelegt → List Mangel
  | none => [.nichtVorgelegt]
  | some v =>
    (if hoechstensZehnJahreAlt v.ausweis.ausgestellt v.am then [] else [Mangel.zuAlt]) ++
    (if Datum.lt erklaerung v.am then [Mangel.nachDerVertragserklaerung] else []) ++
    (if bezugGenuegt g v.ausweis.bezug v.ausweis.aehnlichkeitBestaetigt then [] else [Mangel.bezugGenuegtNicht])

/-- Die offenen Punkte, wenn kein Mangel feststeht. -/
def offenePunkte (erklaerung : Datum) : Option Vorgelegt → List Offen
  | none => []
  | some v =>
    (if v.am = erklaerung then [Offen.vorlageAmTagDerErklaerung] else []) ++
    (if hoechstensZehnJahreAlt v.ausweis.ausgestellt v.am &&
        !hoechstensZehnJahreAlt v.ausweis.ausgestellt erklaerung
     then [Offen.alterZwischenVorlageUndErklaerung] else [])

/-- Prüfung der Vorlagepflicht nach § 4 Abs 1 bis 3 EAVG: Mängel, offene Punkte oder erfüllt. -/
def vorlageErgebnis (g : Gegenstand) (erklaerung : Datum) (v : Option Vorgelegt) : Vorlageergebnis :=
  match maengel g erklaerung v with
  | [] => (match offenePunkte erklaerung v with
           | [] => .erfuellt
           | os => .offen os)
  | ms => .verletzt ms

/-! ## Die Frist von 14 Tagen nach dem Vertragsabschluss -/

/-- Letzter Tag der Aushändigungsfrist ohne Verschiebung: 14 Tage nach dem Vertragsabschluss, der Tag des
    Vertragsabschlusses nicht mitgezählt (§ 4 Abs 1 EAVG, § 902 Abs 1 ABGB). -/
def aushaendigungsende (abschluss : Datum) : Datum := Datum.plusTage abschluss 14

/-- Verschiebt die Tageszahl `t` höchstens `n` Tage nach hinten auf den nächsten Tag, der weder Sonntag noch
    Feiertag ist (§ 903 Satz 3 ABGB). Tageszahl wie `Datum.toTag`; Wochentag nach `Datum.wochentag` (6 = Sonntag). -/
def verschiebeAufWerktag (feiertag : Nat → Bool) : Nat → Nat → Nat
  | 0, t => t
  | n + 1, t => if (t + 5) % 7 == 6 || feiertag t then verschiebeAufWerktag feiertag n (t + 1) else t

/-- Letzter Tag der Aushändigungsfrist, wenn er auf einen Sonntag oder Feiertag fällt, verschoben auf den nächsten
    Werktag (§ 4 Abs 1 EAVG, §§ 902 Abs 1, 903 Satz 3 ABGB). Die Feiertage liefert der Aufrufer (`feiertag`). -/
def aushaendigungsendeMitFeiertagen (feiertag : Datum → Bool) (abschluss : Datum) : Datum :=
  Datum.ofTag (verschiebeAufWerktag (fun t => feiertag (Datum.ofTag t)) 7 (Datum.toTag abschluss + 14))

/-- Wurde der Ausweis spätestens am letzten Tag der Frist ausgehändigt? -/
def aushaendigungRechtzeitig (feiertag : Datum → Bool) (abschluss ausgehaendigt : Datum) : Bool :=
  Datum.le ausgehaendigt (aushaendigungsendeMitFeiertagen feiertag abschluss)

/-- Stand der Aushändigungspflicht nach § 4 Abs 1: rechtzeitig, Frist läuft noch oder versäumt. -/
inductive Aushaendigungsstand where
  /-- Der Ausweis wurde spätestens am letzten Tag der Frist ausgehändigt. -/
  | rechtzeitig
  /-- Noch nicht ausgehändigt, aber der letzte Tag der Frist ist noch nicht vorbei. -/
  | fristLaeuft
  /-- Nicht oder erst nach dem letzten Tag der Frist ausgehändigt. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- Stand der Aushändigung am Tag `heute` (§ 4 Abs 1 EAVG, `aushaendigungsendeMitFeiertagen`): `ausgehaendigt` ist der
    Tag der Aushändigung, `none` heißt, bisher nicht ausgehändigt. -/
def aushaendigungsstand (feiertag : Datum → Bool) (abschluss : Datum) (ausgehaendigt : Option Datum)
    (heute : Datum) : Aushaendigungsstand :=
  let ende := aushaendigungsendeMitFeiertagen feiertag abschluss
  match ausgehaendigt with
  | some d => if Datum.le d ende then .rechtzeitig else .versaeumt
  | none => if Datum.le heute ende then .fristLaeuft else .versaeumt

/-- Die Form, in der ein Ausweis ausgehändigt wird (§ 4 Abs 1 Satz 2, § 10a Abs 2 Satz 5). -/
inductive Form where
  /-- Der Ausweis in digitaler Form. -/
  | digital
  /-- Ein Papierausdruck eines digital vorliegenden Ausweises. -/
  | papierAusdruck
  /-- Eine vollständige Kopie eines Ausweises, der nicht digital vorliegt. -/
  | papierKopie
  deriving DecidableEq, Repr

/-- Genügt die Form der Aushändigung? Stammfassung: „diesen oder eine vollständige Kopie desselben“, jede Form genügt.
    Fassung 2026: Auf Verlangen des Käufers oder Bestandnehmers muss es Papier sein; eine vollständige Kopie ist nur
    zulässig, wenn der Ausweis nicht digital vorliegt (§ 10a Abs 2 Satz 5). -/
def formGenuegt (f : Fassung) (papierVerlangt liegtDigitalVor : Bool) (form : Form) : Bool :=
  match f with
  | .alt2012 => true
  | .neu2026 =>
    match form with
    | .digital => !papierVerlangt
    | .papierAusdruck => true
    | .papierKopie => !liegtDigitalVor

/-! ## Sätze -/

/-- Befund: Ein am 9. Dezember 2016 ausgestellter Ausweis ist am 9. Dezember 2026 noch höchstens zehn Jahre alt, am
    10. Dezember 2026 nicht mehr; der 29. Februar 2016 klemmt auf den 28. Februar 2026 (Zählung wie bei
    `Datum.plusJahre`, ein Modellentscheid). -/
theorem zehn_jahre_grenze :
    hoechstensZehnJahreAlt ⟨2016, 12, 9⟩ ⟨2026, 12, 9⟩ = true ∧
    hoechstensZehnJahreAlt ⟨2016, 12, 9⟩ ⟨2026, 12, 10⟩ = false ∧
    hoechstensZehnJahreAlt ⟨2016, 2, 29⟩ ⟨2026, 2, 28⟩ = true ∧
    hoechstensZehnJahreAlt ⟨2016, 2, 29⟩ ⟨2026, 3, 1⟩ = false := by
  decide

/-- Befund: Ein Ausweis, der am Tag der Vorlage älter als zehn Jahre ist, erfüllt die Vorlagepflicht nie (§ 4 Abs 1: „zu
    diesem Zeitpunkt höchstens zehn Jahre alt“), gleich welcher Gegenstand und welcher Tag der Erklärung. -/
theorem zu_alt_nie_erfuellt (g : Gegenstand) (erklaerung : Datum) (a : Ausweis) (am : Datum)
    (h : hoechstensZehnJahreAlt a.ausgestellt am = false) :
    vorlageErgebnis g erklaerung (some ⟨a, am⟩) ≠ .erfuellt := by
  simp [vorlageErgebnis, maengel, h]

/-- Befund: Ohne vorgelegten Ausweis ist die Pflicht verletzt. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem kein_ausweis_verletzt (g : Gegenstand) (erklaerung : Datum) :
    vorlageErgebnis g erklaerung none = .verletzt [.nichtVorgelegt] := by
  simp [vorlageErgebnis, maengel]

/-- Befund: Wer den Ausweis erst nach dem Tag der Vertragserklärung vorlegt, verletzt § 4 (nie `erfuellt`). -/
theorem spaete_vorlage_verletzt (g : Gegenstand) (erklaerung : Datum) (v : Vorgelegt)
    (h : Datum.lt erklaerung v.am = true) : vorlageErgebnis g erklaerung (some v) ≠ .erfuellt := by
  obtain ⟨a, am⟩ := v
  simp only at h
  by_cases hz : hoechstensZehnJahreAlt a.ausgestellt am = true <;> simp [vorlageErgebnis, maengel, hz, h]

/-- Befund: Die Verschiebung nach § 903 Satz 3 ABGB geht nie hinter den Beginn zurück. -/
theorem verschiebe_nie_frueher (feiertag : Nat → Bool) : ∀ (n t : Nat), t ≤ verschiebeAufWerktag feiertag n t := by
  intro n
  induction n with
  | zero => intro t; simp [verschiebeAufWerktag]
  | succ n ih =>
    intro t
    unfold verschiebeAufWerktag
    split
    · exact Nat.le_trans (Nat.le_succ t) (ih (t + 1))
    · exact Nat.le_refl t

/-- Befund: Fällt der letzte Tag weder auf einen Sonntag noch auf einen Feiertag, so bleibt es beim 14. Tag
    (§ 903 Satz 3 ABGB greift nicht). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ende_ohne_feiertag (feiertag : Nat → Bool) (n t : Nat)
    (hSo : (t + 5) % 7 ≠ 6) (hF : feiertag t = false) :
    verschiebeAufWerktag feiertag (n + 1) t = t := by
  simp [verschiebeAufWerktag, hSo, hF]

/-- Beispiel für das Fristende: Feiertag der Beispiele ist der 8. Dezember 2026 (Mariä Empfängnis). -/
def feiertageBeispiel (d : Datum) : Bool := decide (d = ⟨2026, 12, 8⟩)

set_option maxRecDepth 8192 in
/-- Befund: Ein Vertrag am 24. November 2026 ergibt als 14. Tag den 8. Dezember 2026 (Feiertag): Die Aushändigung ist
    noch am 9. Dezember 2026 rechtzeitig, am 10. Dezember nicht. Ein Vertrag am 10. November 2026 endet am Dienstag,
    24. November 2026 (kein Sonntag, kein Feiertag), einer am Montag, 28. September 2026, am Montag, 12. Oktober 2026.
    Ein Vertrag an einem Sonntag (27. September 2026) endet an einem Sonntag (11. Oktober 2026) und wird auf Montag,
    12. Oktober 2026 verschoben. Der 14. Tag hat immer denselben Wochentag wie der Tag des Vertragsabschlusses. -/
theorem aushaendigungsende_beispiele :
    aushaendigungsende ⟨2026, 11, 24⟩ = ⟨2026, 12, 8⟩ ∧
    aushaendigungsendeMitFeiertagen feiertageBeispiel ⟨2026, 11, 24⟩ = ⟨2026, 12, 9⟩ ∧
    aushaendigungRechtzeitig feiertageBeispiel ⟨2026, 11, 24⟩ ⟨2026, 12, 9⟩ = true ∧
    aushaendigungRechtzeitig feiertageBeispiel ⟨2026, 11, 24⟩ ⟨2026, 12, 10⟩ = false ∧
    aushaendigungsendeMitFeiertagen feiertageBeispiel ⟨2026, 11, 10⟩ = ⟨2026, 11, 24⟩ ∧
    aushaendigungsendeMitFeiertagen feiertageBeispiel ⟨2026, 9, 28⟩ = ⟨2026, 10, 12⟩ ∧
    aushaendigungsende ⟨2026, 9, 27⟩ = ⟨2026, 10, 11⟩ ∧
    aushaendigungsendeMitFeiertagen feiertageBeispiel ⟨2026, 9, 27⟩ = ⟨2026, 10, 12⟩ := by
  decide

set_option maxRecDepth 8192 in
/-- Nicht-Leerheit: Alle drei Stände der Aushändigung werden erreicht (Vertrag am 24. November 2026, Frist bis
    9. Dezember 2026). -/
theorem aushaendigungsstand_beispiele :
    aushaendigungsstand feiertageBeispiel ⟨2026, 11, 24⟩ (some ⟨2026, 12, 9⟩) ⟨2026, 12, 20⟩ = .rechtzeitig ∧
    aushaendigungsstand feiertageBeispiel ⟨2026, 11, 24⟩ none ⟨2026, 12, 9⟩ = .fristLaeuft ∧
    aushaendigungsstand feiertageBeispiel ⟨2026, 11, 24⟩ none ⟨2026, 12, 10⟩ = .versaeumt ∧
    aushaendigungsstand feiertageBeispiel ⟨2026, 11, 24⟩ (some ⟨2026, 12, 10⟩) ⟨2026, 12, 20⟩ = .versaeumt := by
  decide

/-- Beispiele für den Bezug des Ausweises (§ 4 Abs 2 und 3): vergleichbares Nutzungsobjekt ohne Bestätigung genügt;
    vergleichbares Einfamilienhaus nur mit Bestätigung; für ein anderes Gebäude gibt es keine Erleichterung. -/
theorem bezug_beispiele :
    bezugGenuegt .nutzungsobjekt .vergleichbaresNutzungsobjektImGebaeude false = true ∧
    bezugGenuegt .nutzungsobjekt .gesamtesGebaeude false = true ∧
    bezugGenuegt .einfamilienhaus .vergleichbaresGebaeude false = false ∧
    bezugGenuegt .einfamilienhaus .vergleichbaresGebaeude true = true ∧
    bezugGenuegt .gebaeude .vergleichbaresGebaeude true = false ∧
    bezugGenuegt .nutzungsobjekt .vergleichbaresGebaeude true = false := by
  decide

/-- Beispiele für die Form der Aushändigung: Stammfassung jede Form; Fassung 2026 auf Verlangen nur Papier, die Kopie
    nur bei einem nicht digital vorliegenden Ausweis. -/
theorem form_beispiele :
    formGenuegt .alt2012 true true .digital = true ∧
    formGenuegt .neu2026 true true .digital = false ∧
    formGenuegt .neu2026 false true .digital = true ∧
    formGenuegt .neu2026 true true .papierAusdruck = true ∧
    formGenuegt .neu2026 true false .papierKopie = true ∧
    formGenuegt .neu2026 false true .papierKopie = false := by
  decide

/-- Ein Beispielausweis (rechtlich keine Aussage): im Mai 2020 für das Objekt selbst nach der Richtlinie 2010/31/EU
    ausgestellt. -/
def beispielAusweis : Ausweis := { ausgestellt := ⟨2020, 5, 4⟩, herkunft := .rl2010 }

/-- Nicht-Leerheit: Das Ergebnis erreicht `erfuellt`, `verletzt` (kein Ausweis, zu alt, zu spät, falscher Bezug) und
    `offen` (am Tag der Erklärung vorgelegt; im zehnten Jahr bei der Vorlage, am Tag der Erklärung darüber). -/
theorem vorlage_beispiele :
    vorlageErgebnis .nutzungsobjekt ⟨2026, 10, 20⟩ (some ⟨beispielAusweis, ⟨2026, 10, 10⟩⟩) = .erfuellt ∧
    vorlageErgebnis .nutzungsobjekt ⟨2026, 10, 20⟩ none = .verletzt [.nichtVorgelegt] ∧
    vorlageErgebnis .nutzungsobjekt ⟨2026, 10, 20⟩
      (some ⟨{ beispielAusweis with ausgestellt := ⟨2016, 3, 15⟩ }, ⟨2026, 10, 10⟩⟩) = .verletzt [.zuAlt] ∧
    vorlageErgebnis .nutzungsobjekt ⟨2026, 10, 20⟩ (some ⟨beispielAusweis, ⟨2026, 10, 21⟩⟩)
      = .verletzt [.nachDerVertragserklaerung] ∧
    vorlageErgebnis .gebaeude ⟨2026, 10, 20⟩
      (some ⟨{ beispielAusweis with bezug := .vergleichbaresGebaeude }, ⟨2026, 10, 10⟩⟩)
      = .verletzt [.bezugGenuegtNicht] ∧
    vorlageErgebnis .nutzungsobjekt ⟨2026, 10, 20⟩ (some ⟨beispielAusweis, ⟨2026, 10, 20⟩⟩)
      = .offen [.vorlageAmTagDerErklaerung] ∧
    vorlageErgebnis .nutzungsobjekt ⟨2026, 12, 20⟩
      (some ⟨{ beispielAusweis with ausgestellt := ⟨2016, 12, 15⟩ }, ⟨2026, 12, 10⟩⟩)
      = .offen [.alterZwischenVorlageUndErklaerung] := by
  decide

end AustrianLawLean.EAVG.Vorlage

import AustrianLawLean.Tanzschulen.Gemeinsam

/-!
# Wiener Tanzschulgesetz 1996: Zuverlässigkeit (§ 4 Abs 1 Z 1), Befugnis nach Anzeige, Fortführung (§§ 2, 4, 13, 29)

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000174, Fassung vom 20. Dezember 2026. Die zitierten
Bestimmungen gelten in der Fassung LGBl. Nr. 40/2024 (§ 2 seit 5. März 2025, § 4 seit 5. März 2025,
§ 13 seit 5. März 2025, § 29 seit 5. März 2025).

Zitate (Dokumentnummern `LWI…`):
* **§ 2 Abs 1** (`LWI40017086`): „Liegen die persönlichen Voraussetzungen (§ 3) vor und ist die
  Unterrichtsstätte zur Erteilung von Tanzunterricht geeignet (§ 14), so ist die Tanzschulwerberin bzw.
  der Tanzschulwerber zur Erteilung von Tanzunterricht befugt, wenn die Behörde die Erteilung von
  Tanzunterricht nicht binnen einem Monat ab Einlangen der vollständigen Anzeige untersagt.“
* **§ 4 Abs 1 Z 1** (`LWI40017088`, Auszug): „Die Zuverlässigkeit einer natürlichen Person ist nicht
  gegeben, wenn: 1. sie von einem Gericht wegen einer mit Vorsatz begangenen strafbaren Handlung zu einer
  drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen
  rechtskräftig verurteilt wurde und die Verurteilung noch nicht getilgt ist, …“
* **§ 13 Abs 1 Z 3** (`LWI40017097`, Auszug): „den Kindern und Wahlkindern sowie den Kindern der
  Wahlkinder der Tanzschulinhaberin bzw. des Tanzschulinhabers bis zur Vollendung des 24. Lebensjahres
  unter den Voraussetzungen der Z 2“. Die Voraussetzungen der Z 2 (Rechtsnachfolge von Todes wegen oder
  Schenkung auf den Todesfall) sind nicht modelliert.
* **§ 29 Abs 1 und 2** (`LWI40017104`, Auszug): Abs 1 „… mit einer Geldstrafe bis zu 3 500 Euro …“,
  Abs 2 „… mit einer Geldstrafe bis zu 2 100 Euro …“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Tanzschule" --gericht Vwgh` (9 Treffer; die gezeigten betreffen
andere Gesetze, etwa das NÖ Veranstaltungsgesetz 2007 und das Tanzlehranstaltengesetz 1923) und
`--suchworte "Tanzschulgesetz" --gericht Lvwg` (1 Treffer, Straßenkunst, Wiener Veranstaltungsgesetz).
Keine Entscheidung zu den hier modellierten Paragraphen gefunden. Die Modelle sind deshalb aus dem
Wortlaut gebildet.

## Befunde

* **Ausschluss nach Z 1 nur bei vollen Voraussetzungen:** Eine Verurteilung schließt die Zuverlässigkeit nach Z 1 nur aus, wenn sie vorsätzlich,
  rechtskräftig und nicht getilgt ist und die Strafe über drei Monate Freiheit oder über 180 Tagessätze liegt. Fahrlässige, getilgte oder
  nicht rechtskräftige Verurteilungen schließen nach Z 1 nicht aus. Ein Wert `some false` heißt nur ‚nicht nach Z 1
  ausgeschlossen‘: Z 2 (Insolvenz), Abs 3 (juristische Personen) und Abs 4 (vergleichbare ausländische
  Straftaten) können dennoch ausschließen und sind nicht modelliert.
* **Die Grenzen liegen beidseitig (`wr_ausschluss_grenze`):** Genau drei Monate und genau 180 Tagessätze genügen noch; schon drei Monate und ein Tag
  oder 181 Tagessätze schließen aus. Die Freiheitsstrafe geht in Monaten und Tagen ein (`Gemeinsam.tanz_strafe_grenze`); eine Eingabe mit 28 oder mehr überzähligen Tagen ist
  keine mögliche Eingabe und gibt `none`.
* **Befugnis nach Anzeige (`wr_befugnis_grenze`):** § 2 Abs 1 sagt, wer die Voraussetzungen erfüllt, ist befugt, „wenn die Behörde die Erteilung von Tanzunterricht nicht binnen
  einem Monat ab Einlangen der vollständigen Anzeige untersagt“. Das ist eine hinreichende Bedingung: Der Monat ist ab dem Tag des Einlangens gerechnet
  (`Gemeinsam.untersagtBinnenMonaten`, mit der offenen Verschiebung des Fristendes nach § 33 Abs 2 AVG). Wurde nicht binnen der Frist untersagt, die Frist ist abgelaufen und die
  Voraussetzungen (§§ 3, 14) sind erfüllt, ist das Ergebnis `ja`. Eine Untersagung binnen der Frist oder fehlende Voraussetzungen ergeben `offen`, nicht `nein`
  (`ohne_voraussetzungen_nie_ja`, `untersagung_in_frist_nie_ja`): § 2 Abs 1 regelt den Fall nicht; Befugnisse aus anderen Quellen (etwa § 13) sind nicht modelliert.
* **Fortführung durch Kinder (`wr_fortfuehrung_grenze`):** § 13 Abs 1 Z 3 nennt Kinder, Wahlkinder und Kinder der Wahlkinder (keine Enkel). Das Alter ist die einzige
  Bedingung, die hier modelliert ist; es rechnet aus Geburtstag und Stichtag (`Gemeinsam.fortfuehrungAlter`). Bis zum Tag vor dem 24. Geburtstag steht das Alter
  nicht entgegen, nach dem 24. Geburtstag steht es entgegen, am 24. Geburtstag selbst ist es offen. Ob die Altersgrenze für alle drei Gruppen oder nur für die zuletzt genannte gilt,
  sagt der Satzbau nicht; die Lesart ist eine Eingabe. Enkel nennt die Z 3 nicht, aus ihr allein folgt weder ja noch nein (`offen`).
* **Höchstbeträge:** § 29 Abs 1 droht bis zu 3 500 Euro, Abs 2 bis zu 2 100 Euro; die Beträge sind nur zitiert (nicht modelliert).

**Annahmen und Lesarten:**
* *Annahme (Freiheitsstrafe):* Die Freiheitsstrafe geht in ganzen Monaten und überzähligen Tagen ein (Tage unter einem Monat, höchstens 27). „Drei Monate übersteigend“
  heißt dann: mehr als drei Monate, oder genau drei Monate und mindestens ein Tag. Strafen in Wochen oder Jahren sind vorher in Monate und Tage umzurechnen.
* *Fristen:* Die Frist „binnen einem Monat ab Einlangen der vollständigen Anzeige“ ist über `Grundlagen.Fristende` gerechnet (Tag des Einlangens zählt nicht mit;
  Lesart). Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt, ist offen.
* *Tatsachen als Eingabe:* Vorsatz, Rechtskraft und Tilgung, die Voraussetzungen der §§ 3 und 14 (als eine Eingabe) und der Tag der Untersagung sind Eingaben, keine Voreinstellungen.

## Nicht modelliert

Die folgenden Paragraphen und Absätze sind nicht modelliert. Ihr Text ist nicht ausgewertet, soweit er
oben nicht zitiert oder unten als gelesen genannt ist; die Aufzählung nennt nur ihre Stellen, keine Inhalte:
* § 2 Abs 2 und 3, §§ 3, 5, § 4 Abs 1 Z 2 (Insolvenz), Abs 2 (Sanierungsplan), Abs 3 (juristische Personen) und Abs 4 („Die Gründe
  für den Ausschluss der Zuverlässigkeit liegen auch bei Verwirklichung vergleichbarer gerichtlicher
  Straftatbestände im Ausland vor.“, `LWI40017088`), §§ 6, 8, 10, 12, § 13 Abs 1 Z 1, 2, 4, 5 und
  Abs 2 und 3 (Anzeige des Fortführungsrechts, auf das § 29 Abs 1 Z 1 verweist), §§ 14 bis 15a, §§ 16
  bis 26, § 29 Abs 1 Z 1 bis 3 und Ersatzfreiheitsstrafe, Abs 2 bis auf den Höchstbetrag von 2 100 Euro
  und Abs 3, § 30.
* Gelesen (Gesamtfassung vom 20. Dezember 2026) und ohne Einfluss auf die modellierten Stellen: § 1 (Geltungsbereich: gewerbsmäßiger
  Unterricht in Gesellschaftstänzen, nicht künstlerische Tänze und Pflege traditioneller Volkstänze), § 7 und § 9 (entfallen,
  LGBl. Nr. 40/2024), § 11 (Verlegung), §§ 27, 28 (Wirkungsbereich, Zuständigkeit), § 31 (frühere Bewilligungen), § 32 (Inkrafttreten),
  § 33 (Umsetzungshinweis).
* §§ 3 und 14 sind nicht modelliert; die Befugnis nach § 2 Abs 1 fragt deshalb nach beiden zusammen als einer Eingabe (Tatsache).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 13, 29 Wiener Tanzschulgesetz 1996 | `wr_ausschluss_grenze`, `wr_unter_grenze_nie_ausschluss`, `wr_befugnis_grenze`, `wr_fortfuehrung_grenze`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Tanzschulen.Gemeinsam

namespace AustrianLawLean.WrTanzG.Bewilligung

/-- Eine gerichtliche Verurteilung. Alle Felder sind Tatsachen aus den Eingaben und haben keine Voreinstellung. -/
structure Verurteilung where
  /-- Die Tat wurde mit Vorsatz begangen (§ 4 Abs 1 Z 1). -/
  vorsaetzlich : Bool
  /-- Die Verurteilung ist rechtskräftig (§ 4 Abs 1 Z 1). -/
  rechtskraeftig : Bool
  /-- Die Verurteilung ist getilgt (`true`) oder nicht getilgt (`false`) (§ 4 Abs 1 Z 1). -/
  getilgt : Bool
  /-- Die verhängte Strafe. -/
  strafe : Strafe
  deriving Repr

/-- § 4 Abs 1 Z 1: Die Zuverlässigkeit ist nach Z 1 nicht gegeben, wenn die Verurteilung vorsätzlich, rechtskräftig und nicht getilgt ist und die Strafe
über drei Monate Freiheit oder über 180 Tagessätze Geld liegt. `some false` heißt nur ‚nicht nach Z 1 ausgeschlossen‘, nicht „zuverlässig“ (Z 2, Abs 3 und Abs 4 sind
nicht modelliert). `none`: eine Strafe, die es nicht geben kann (28 oder mehr überzählige Tage). -/
def ausschlussNachZ1 (v : Verurteilung) : Option Bool :=
  (strafeUebersteigt v.strafe).map fun u => v.vorsaetzlich && v.rechtskraeftig && !v.getilgt && u

/-- Ein vorsätzlicher, rechtskräftiger, nicht getilgter Fall mit der angegebenen Freiheitsstrafe. -/
def freiheitsFall (monate tage : Nat) : Verurteilung :=
  { vorsaetzlich := true, rechtskraeftig := true, getilgt := false, strafe := .freiheit monate tage }

/-- Ein vorsätzlicher, rechtskräftiger, nicht getilgter Fall mit der angegebenen Geldstrafe. -/
def geldFall (tagessaetze : Nat) : Verurteilung :=
  { vorsaetzlich := true, rechtskraeftig := true, getilgt := false, strafe := .geld tagessaetze }

/-- Grenzen von § 4 Abs 1 Z 1 auf beiden Seiten: Genau drei Monate Freiheitsstrafe schließen nicht aus, drei Monate und ein Tag schon; genau 180 Tagessätze
nicht, 181 schon. 28 überzählige Tage sind keine mögliche Eingabe (`none`). -/
theorem wr_ausschluss_grenze :
    ausschlussNachZ1 (freiheitsFall 3 0) = some false ∧ ausschlussNachZ1 (freiheitsFall 3 1) = some true ∧
    ausschlussNachZ1 (freiheitsFall 4 0) = some true ∧ ausschlussNachZ1 (geldFall 180) = some false ∧
    ausschlussNachZ1 (geldFall 181) = some true ∧ ausschlussNachZ1 (freiheitsFall 3 28) = none := by decide

/-- Nicht-Leerheit: Eine fahrlässige Tat (Vorsatz fehlt) schließt nach Z 1 nicht aus, auch bei langer Strafe (zwölf Monate Freiheitsstrafe); eine getilgte Verurteilung (200 Tagessätze)
ebenso. -/
example :
    ausschlussNachZ1 { vorsaetzlich := false, rechtskraeftig := true, getilgt := false, strafe := .freiheit 12 0 } = some false ∧
    ausschlussNachZ1 { vorsaetzlich := true, rechtskraeftig := true, getilgt := true, strafe := .geld 200 } = some false := by
  decide

/-- Befund (allgemein): Eine Strafe, die die Grenze nicht übersteigt, schließt nach Z 1 nie aus, bei allen Tatsachen. -/
theorem wr_unter_grenze_nie_ausschluss (v : Verurteilung) (h : strafeUebersteigt v.strafe = some false) :
    ausschlussNachZ1 v = some false := by
  simp [ausschlussNachZ1, h]

/-- Befund (allgemein): Ist die Verurteilung nicht rechtskräftig, schließt sie nach Z 1 nie aus. -/
theorem wr_nicht_rechtskraeftig_nie_ausschluss (v : Verurteilung) (h : v.rechtskraeftig = false) :
    ausschlussNachZ1 v ≠ some true := by
  unfold ausschlussNachZ1
  cases strafeUebersteigt v.strafe <;> simp [h]

/-- § 2 Abs 1: Befugnis nach Anzeige. Die persönlichen Voraussetzungen (§ 3) und die Eignung der Unterrichtsstätte (§ 14) sind eine Eingabe (Tatsache). Eingaben
außerdem: der Tag des Einlangens der vollständigen Anzeige, der heutige Tag und der Tag einer Untersagung (`none`: keine). Wer die Voraussetzungen erfüllt, ist befugt, „wenn die Behörde die Erteilung von Tanzunterricht nicht binnen einem Monat ab Einlangen der vollständigen Anzeige untersagt“; das ist hinreichend, nicht notwendig. `ja`: Voraussetzungen erfüllt, nicht binnen der Frist untersagt (eine späte Untersagung
zählt nicht) und die Frist ist abgelaufen. Sonst `offen`: bei Untersagung binnen der Frist, bei fehlenden Voraussetzungen und solange die Frist läuft sagt Abs 1 nichts
(Schweigen ist nicht `nein`). `none`: eine Zeitfolge, die es nicht geben kann. -/
def befugnisNachAbs1 (voraussetzungen : Bool) (einlangen heute : Datum) (untersagtAm : Option Datum) : Option Wertung :=
  (untersagtBinnenMonaten 1 einlangen heute untersagtAm).map fun u =>
    match u with
    | .nein => if voraussetzungen && fristAbgelaufen 1 einlangen heute = .ja then .ja else .offen
    | _ => .offen

/-- Grenzen von § 2 Abs 1 (Einlangen Montag, 1. 3. 2027; der Monat endet Donnerstag, 1. 4.): Am 1. 4. läuft die Frist noch (`offen`), am 2. 4. ist sie abgelaufen (`ja`). Eine Untersagung am 1. 4.
ist binnen der Frist (`offen`); eine Untersagung am 2. 4. kommt zu spät (`ja`, geprüft am 20. 4.). Ohne die Voraussetzungen bleibt es `offen`. Eine Untersagung vor dem Einlangen ist keine mögliche Eingabe. -/
theorem wr_befugnis_grenze :
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none = some .offen ∧
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ none = some .ja ∧
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 4, 1⟩) = some .offen ∧
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 4, 2⟩) = some .ja ∧
    befugnisNachAbs1 false ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ none = some .offen ∧
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ (some ⟨2027, 2, 1⟩) = none := by decide +kernel

/-- Befund (allgemein): Ohne die Voraussetzungen der §§ 3 und 14 ist die Befugnis nach Abs 1 nie `ja`, bei jeder Zeitfolge. -/
theorem ohne_voraussetzungen_nie_ja (e h : Datum) (u : Option Datum) : befugnisNachAbs1 false e h u ≠ some .ja := by
  unfold befugnisNachAbs1
  cases untersagtBinnenMonaten 1 e h u with
  | none => simp
  | some w => cases w <;> simp

/-- Befund (allgemein): Wurde binnen der Frist untersagt, ist die Befugnis nach Abs 1 `offen`, nicht `nein` und nicht `ja`, bei allen Voraussetzungen. -/
theorem untersagung_in_frist_nie_ja (v : Bool) (e h : Datum) (u : Option Datum)
    (hu : untersagtBinnenMonaten 1 e h u = some .ja) : befugnisNachAbs1 v e h u = some .offen := by
  simp [befugnisNachAbs1, hu]

/-- § 13 Abs 1 Z 3: Das Alter der Fortführung durch Kinder, Wahlkinder und Kinder der Wahlkinder (die Z 3 nennt keine Enkel: dafür `offen`); sonst
`Gemeinsam.fortfuehrungAlter`. -/
def fortfuehrungAlter (grenzeFuerAlle : Wertung) (g : Nachkomme) (geburt stichtag : Datum) : Option Wertung :=
  (Tanzschulen.Gemeinsam.fortfuehrungAlter grenzeFuerAlle g geburt stichtag).map fun w => if g = .enkel then .offen else w

/-- Grenzen von § 13 Abs 1 Z 3 (Geburtstag 1. 3. 2003): Ein Kind ist am Tag vor dem 24. Geburtstag im Alter (`ja`), am Geburtstag `offen`, danach nicht mehr (`nein`). Für Enkel
sagt Z 3 nichts (`offen`). -/
theorem wr_fortfuehrung_grenze :
    fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 2, 28⟩ = some .ja ∧
    fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    fortfuehrungAlter .ja .enkel ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .offen := by decide +kernel

end AustrianLawLean.WrTanzG.Bewilligung

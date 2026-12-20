import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Tanzschulgesetz 1996: Zuverlässigkeit (§ 4 Abs 1 Z 1), Befugnis nach Anzeige, Fortführung (§§ 2, 4, 13, 29)

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000174, Fassung vom 14. Dezember 2026. Die zitierten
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

* **Ausschluss nach Z 1 nur bei vollen Voraussetzungen (`ausschlussNachZ1`):** Eine Verurteilung
  schließt die Zuverlässigkeit nach Z 1 nur aus, wenn sie vorsätzlich, rechtskräftig und nicht getilgt
  ist und die Strafe über drei Monate Freiheit oder über 180 Tagessätze liegt. Fahrlässige, getilgte oder
  nicht rechtskräftige Verurteilungen schließen nach Z 1 nicht aus. `false` heißt nur ‚nicht nach Z 1
  ausgeschlossen‘: Z 2 (Insolvenz), Abs 3 (juristische Personen) und Abs 4 (vergleichbare ausländische
  Straftaten) können dennoch ausschließen und sind nicht modelliert.
* **Die Grenzen liegen beidseitig (`drei_monate_kein_ausschluss`, `drei_monate_ein_tag_ausschluss`,
  `vier_monate_ausschluss`, `_180_tagessaetze_kein_ausschluss`, `_181_tagessaetze_ausschluss`):** Genau
  drei Monate und genau 180 Tagessätze genügen noch; schon drei Monate und ein Tag oder 181 Tagessätze
  schließen aus (die Freiheitsstrafe geht in Monaten und Tagen ein, siehe Lesart unten).
* **Befugnis nach Anzeige (`befugnisNachAbs1`):** Die Befugnis nach § 2 Abs 1 setzt voraus, dass die
  Behörde nicht binnen einem Monat untersagt. Ob eine Untersagung binnen der Frist ergangen ist, ist eine
  Eingabe (`Wertung`); die Berechnung des Fristendes ist nicht modelliert (siehe „Nicht modelliert“).
  Fehlen die Voraussetzungen (§§ 3, 14), sagt § 2 Abs 1 nichts: das Ergebnis ist `offen`, nicht `nein`.
* **Fortführung durch Kinder (`kindFortfuehrungAlter`, `kind_23_fortfuehrung`, `kind_24_keine_fortfuehrung`):**
  Das Alter ist die einzige Bedingung des § 13 Abs 1 Z 3, die hier modelliert ist. Das Modell zählt
  vollendete Jahre: Bei 23 vollendeten Jahren läuft das 24. Lebensjahr noch, die Fortführung gilt. Mit
  der Vollendung des 24. Lebensjahres (24 vollendete Jahre) endet sie.

**Annahmen und Lesarten:**
* *Annahme (Normalform):* Die Tage unter einem Monat erzwingt der Typ nicht; `freiheit 2 40` wäre nicht
  normalisiert und gälte als „nicht über drei Monate“.
* *Lesart (`nein`):* Das `nein` bei einer Untersagung binnen der Frist heißt nur: keine Befugnis nach § 2 Abs 1;
  Befugnisse aus anderen Quellen (etwa § 13) sind nicht modelliert.
* *Annahme (Freiheitsstrafe):* Die Freiheitsstrafe geht in ganzen Monaten und überzähligen Tagen ein
  (`Strafe.freiheit monate tage`, die Tage unter einem Monat, höchstens 27). „Drei Monate übersteigend“
  heißt dann: mehr als drei Monate, oder genau drei Monate und mindestens ein Tag. Strafen in Wochen oder
  Jahren sind vorher in Monate und Tage umzurechnen.
* *Fristen:* Die Frist „binnen einem Monat ab Einlangen der vollständigen Anzeige“ ist nicht von Hand
  gerechnet. Das Modell nimmt als Eingabe, ob binnen der Frist untersagt wurde; das Fristende nach den
  Bausteinen in `Grundlagen.Fristende` (Feiertage, Regel des Verfahrens) ist nicht modelliert.
* *Tatsachen als Eingabe:* Vorsatz, Rechtskraft und Tilgung sind Eingaben, keine Voreinstellungen.

## Nicht modelliert

Die folgenden Paragraphen und Absätze sind nicht modelliert. Ihr Text ist nicht ausgewertet, soweit er
oben nicht zitiert oder unten als gelesen genannt ist; die Aufzählung nennt nur ihre Stellen, keine Inhalte:
* § 2 Abs 1 im Übrigen (das Fristende der Untersagung binnen einem Monat) und Abs 2 und 3, §§ 3, 5,
  § 4 Abs 1 Z 2 (Insolvenz), Abs 2 (Sanierungsplan), Abs 3 (juristische Personen) und Abs 4 („Die Gründe
  für den Ausschluss der Zuverlässigkeit liegen auch bei Verwirklichung vergleichbarer gerichtlicher
  Straftatbestände im Ausland vor.“, `LWI40017088`), §§ 6, 8, 10, 12, § 13 Abs 1 Z 1, 2, 4, 5 und
  Abs 2 und 3 (Anzeige des Fortführungsrechts, auf das § 29 Abs 1 Z 1 verweist), §§ 14 bis 15a, §§ 16
  bis 26, § 29 Abs 1 Z 1 bis 3 und Ersatzfreiheitsstrafe, Abs 2 bis auf den Höchstbetrag von 2 100 Euro
  und Abs 3, §§ 30, 31.
* Gelesen (Gesamtfassung vom 20. Dezember 2026) und ohne Einfluss auf die modellierten Stellen: § 1 (Geltungsbereich: gewerbsmäßiger
  Unterricht in Gesellschaftstänzen, nicht künstlerische Tänze und Pflege traditioneller Volkstänze), § 7 und § 9 (entfallen,
  LGBl. Nr. 40/2024), § 11 (Verlegung), §§ 27, 28 (Wirkungsbereich, Zuständigkeit), § 31 (frühere Bewilligungen), § 32 (Inkrafttreten),
  § 33 (Umsetzungshinweis).
* § 3 und § 14 sind nicht modelliert; die Befugnis nach § 2 Abs 1 fragt deshalb nach beiden zusammen
  als einer Eingabe (`voraussetzungen`, Tatsache).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 13, 29 Wiener Tanzschulgesetz 1996 | `ausschlussNachZ1`, `befugnisNachAbs1`, `unter_grenze_nie_ausschluss`

open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.WrTanzG.Bewilligung

/-- Strafe aus einer Verurteilung nach § 4 Abs 1 Z 1: Freiheitsstrafe in ganzen Monaten und
    überzähligen Tagen (unter einem Monat) oder Geldstrafe in Tagessätzen. -/
inductive Strafe where
  | freiheit (monate tage : Nat)
  | geld (tagessaetze : Nat)
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung. Alle Felder sind Tatsachen aus den Eingaben und haben keine
    Voreinstellung. -/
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

/-- § 4 Abs 1 Z 1, Teil „drei Monate übersteigenden Freiheitsstrafe oder … mehr als 180 Tagessätzen“:
    Eine Freiheitsstrafe übersteigt drei Monate, wenn sie mehr als drei Monate beträgt oder genau drei
    Monate und mindestens einen Tag. -/
def strafeUebersteigt : Strafe → Bool
  | .freiheit monate tage => decide (3 < monate ∨ (monate = 3 ∧ 0 < tage))
  | .geld tagessaetze => decide (180 < tagessaetze)

/-- § 4 Abs 1 Z 1: Die Zuverlässigkeit ist nach Z 1 nicht gegeben, wenn die Verurteilung vorsätzlich,
    rechtskräftig und nicht getilgt ist und die Strafe über drei Monate Freiheit oder über 180
    Tagessätze Geld liegt. `false` heißt nur ‚nicht nach Z 1 ausgeschlossen‘, nicht „zuverlässig“
    (Z 2, Abs 3 und Abs 4 sind nicht modelliert). -/
def ausschlussNachZ1 (v : Verurteilung) : Bool :=
  v.vorsaetzlich && v.rechtskraeftig && !v.getilgt && strafeUebersteigt v.strafe

/-- § 2 Abs 1: Befugnis nach Anzeige. `voraussetzungen` fasst die persönlichen Voraussetzungen (§ 3)
    und die Eignung der Unterrichtsstätte (§ 14) zusammen (Tatsache). `binnenMonatUntersagt` sagt, ob
    die Behörde binnen einem Monat ab Einlangen der vollständigen Anzeige untersagt hat (`ja`: ja, `nein`:
    nein, `offen`: noch nicht entschieden). Wurde binnen der Frist untersagt, entsteht die Befugnis
    nach Abs 1 nicht (`nein`); sind die Voraussetzungen erfüllt und wurde nicht binnen der Frist
    untersagt, ist sie gegeben (`ja`). Fehlen die Voraussetzungen, sagt Abs 1 nichts (`offen`). -/
def befugnisNachAbs1 (voraussetzungen : Bool) (binnenMonatUntersagt : Wertung) : Wertung :=
  match binnenMonatUntersagt with
  | .ja => .nein
  | .nein => if voraussetzungen then .ja else .offen
  | .offen => .offen

/-- § 13 Abs 1 Z 3: Kinder können bis zur Vollendung des 24. Lebensjahres fortführen (nur das Alter). -/
def kindFortfuehrungAlter (alter : Nat) : Bool := decide (alter < 24)

/-- § 29 Abs 1 und 2: Höchstbeträge der Geldstrafe in Cent. -/
def strafeMax (abs1 : Bool) : Nat := if abs1 then 350000 else 210000

/-! ## Beispiele und Sätze -/

/-- Ein vorsätzlicher, rechtskräftiger, nicht getilgter Fall mit der angegebenen Freiheitsstrafe. -/
def freiheitsFall (monate tage : Nat) : Verurteilung :=
  { vorsaetzlich := true, rechtskraeftig := true, getilgt := false, strafe := .freiheit monate tage }

/-- Ein vorsätzlicher, rechtskräftiger, nicht getilgter Fall mit der angegebenen Geldstrafe. -/
def geldFall (tagessaetze : Nat) : Verurteilung :=
  { vorsaetzlich := true, rechtskraeftig := true, getilgt := false, strafe := .geld tagessaetze }

/-- Befund: Genau drei Monate Freiheitsstrafe schließen nicht aus, drei Monate und ein Tag schon. -/
theorem drei_monate_kein_ausschluss : ausschlussNachZ1 (freiheitsFall 3 0) = false := by decide

theorem drei_monate_ein_tag_ausschluss : ausschlussNachZ1 (freiheitsFall 3 1) = true := by decide

theorem vier_monate_ausschluss : ausschlussNachZ1 (freiheitsFall 4 0) = true := by decide

/-- Befund: Genau 180 Tagessätze schließen nicht aus, 181 schon. -/
theorem _180_tagessaetze_kein_ausschluss : ausschlussNachZ1 (geldFall 180) = false := by decide

theorem _181_tagessaetze_ausschluss : ausschlussNachZ1 (geldFall 181) = true := by decide

/-- Befund: Eine fahrlässige Tat (Vorsatz fehlt) schließt nach § 4 Abs 1 Z 1 nicht aus, auch bei
    langer Strafe. Beispiel: zwölf Monate Freiheitsstrafe. -/
theorem fahrlaessig_kein_ausschluss :
    ausschlussNachZ1
      { vorsaetzlich := false, rechtskraeftig := true, getilgt := false, strafe := .freiheit 12 0 } = false := by
  decide

/-- Befund: Eine getilgte Verurteilung schließt nicht aus. Beispiel: 200 Tagessätze, getilgt. -/
theorem getilgt_kein_ausschluss :
    ausschlussNachZ1
      { vorsaetzlich := true, rechtskraeftig := true, getilgt := true, strafe := .geld 200 } = false := by
  decide

/-- Befund (allgemein): Ist die Verurteilung nicht rechtskräftig, schließt sie nach Z 1 nie aus. -/
theorem nicht_rechtskraeftig_nie_ausschluss (v : Verurteilung) (h : v.rechtskraeftig = false) :
    ausschlussNachZ1 v = false := by
  simp [ausschlussNachZ1, h]

/-- Befund (allgemein): Eine Strafe, die die Grenze nicht übersteigt, schließt nach Z 1 nie aus, bei
    allen Tatsachen. -/
theorem unter_grenze_nie_ausschluss (v : Verurteilung) (h : strafeUebersteigt v.strafe = false) :
    ausschlussNachZ1 v = false := by
  simp [ausschlussNachZ1, h]

/-- Wurde binnen eines Monats untersagt, besteht die Befugnis nach Abs 1 nicht, auch bei erfüllten
    Voraussetzungen (entfaltet die Definition). -/
theorem untersagung_binnen_monat : befugnisNachAbs1 true .ja = .nein := by decide

/-- Ohne Untersagung binnen der Frist und mit erfüllten Voraussetzungen ist die Befugnis erteilt (entfaltet die Definition). -/
theorem ohne_untersagung_befugt : befugnisNachAbs1 true .nein = .ja := by decide

/-- Fehlen die Voraussetzungen, sagt § 2 Abs 1 nichts, auch wenn nicht untersagt wurde (entfaltet die Definition). -/
theorem ohne_voraussetzungen_offen : befugnisNachAbs1 false .nein = .offen := by decide

/-- Ist die Untersagung binnen der Frist noch nicht entschieden, bleibt das Ergebnis offen (entfaltet die Definition). -/
theorem untersagung_offen : befugnisNachAbs1 true .offen = .offen := by decide

/-- Befund: Bei 23 vollendeten Jahren gilt die Fortführung noch, bei 24 nicht mehr. -/
theorem kind_23_fortfuehrung : kindFortfuehrungAlter 23 = true := by decide

theorem kind_24_keine_fortfuehrung : kindFortfuehrungAlter 24 = false := by decide

/-- Der Höchstbetrag nach § 29 Abs 1 liegt über dem nach Abs 2 (Vergleich der Beträge, entfaltet die Definition). -/
theorem abs1_hoeher_als_abs2 : strafeMax true > strafeMax false := by decide

/-- Die Höchstbeträge sind 3 500 Euro (Abs 1) und 2 100 Euro (Abs 2), in Cent (entfaltet die Definition). -/
theorem strafe_betraege : strafeMax true = 350000 ∧ strafeMax false = 210000 := by decide

/-- Sind die Voraussetzungen erfüllt und wurde nicht binnen der Frist untersagt, ist die Befugnis
    gegeben; fehlen sie, sagt Abs 1 nichts (`offen`) (entfaltet die Definition). -/
theorem voraussetzungen_entscheiden :
    befugnisNachAbs1 true .nein = .ja ∧ befugnisNachAbs1 false .nein = .offen := by decide

end AustrianLawLean.WrTanzG.Bewilligung

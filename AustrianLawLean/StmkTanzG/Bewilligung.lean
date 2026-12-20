import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Tanzschulgesetz 2014: Ausschluss (§ 5 Abs 1 Z 1), Berechtigung nach Anzeige, Fortbetrieb (§§ 5, 7, 15); Fristen §§ 9, 14 nur zitiert

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001173, Fassung vom 14. Dezember 2026
(LGBl. Nr. 65/2014 in der Fassung LGBl. Nr. 68/2025; die zitierten Paragraphen gelten unverändert in der Stammfassung LGBl. Nr. 65/2014,
abgeglichen mit der Gesamtfassung vom 20. Dezember 2026).

Zitate (Dokumentnummern `LST…`):
* **§ 5 Abs 1 Z 1** (`LST40016826`, Auszug): „Gewerbsmäßiger Tanzunterricht darf nicht erteilt werden,
  wenn 1. die/der Anzeigende wegen einer gerichtlich strafbaren Handlung zu einer drei Monate
  übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen verurteilt wurde
  und die Verurteilung nicht getilgt ist.“
* **§ 7 Abs 2** (`LST40016828`, Auszug): „… hat die Bezirksverwaltungsbehörde Überprüfungen
  durchzuführen und im Fall der Nichterfüllung die Erteilung von Tanzunterricht binnen vier Monaten nach
  Erhalt der vollständigen Anzeige mit Bescheid zu untersagen.“
* **§ 7 Abs 1** (`LST40016828`): „Bei Vorliegen einer gemäß § 3 vollständigen Anzeige ist die/der
  Anzeigende berechtigt, Tanzunterricht in der angezeigten Form zu erteilen.“
* **§ 9 Abs 5** (`LST40016830`): „Scheidet die Geschäftsführerin/der Geschäftsführer aus, so ist binnen
  3 Monaten eine neue Geschäftsführerin/ein neuer Geschäftsführer zu bestellen.“
* **§ 14 Abs 1 Satz 3 und 4** (`LST40016835`, Auszug): „Der Rechtsübergang ist der
  Bezirksverwaltungsbehörde innerhalb einer Frist von sechs Monaten anzuzeigen. Die Berechtigung der
  Rechtsnachfolgerin/des Rechtsnachfolgers endigt nach Ablauf von sechs Monaten ab Eintragung der
  Umgründung im Firmenbuch, wenn der Rechtsübergang innerhalb dieser Frist nicht angezeigt wurde.“
* **§ 15 Abs 1 Z 3** (`LST40016836`, Auszug): „Kindern, Wahlkindern und Enkeln und Kindern der
  Wahlkinder bis zur Vollendung des 24. Lebensjahres unter den Voraussetzungen der Z. 2“.
* **§ 24 Abs 2** (`LST40016845`): „… mit Geldstrafen bis zu 2200 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Tanzschule" --gericht Vwgh` (9 Treffer, siehe Dateikopf von
`WrTanzG/Bewilligung.lean`; keiner betrifft das Steiermärkische Tanzschulgesetz 2014 erkennbar) und
`--suchworte "Tanzschulgesetz" --gericht Lvwg` (1 Treffer, anderer Gegenstand). Die Modelle sind aus dem
Wortlaut gebildet.

## Befunde

* **Wortlaut nennt keinen Vorsatz (`ausschlussNachZ1`):** Anders als § 4 Abs 1 Z 1 des Wiener
  Tanzschulgesetzes 1996 nennt § 5 Abs 1 Z 1 weder Vorsatz noch Rechtskraft. Das Modell hat für beides kein
  Feld und fragt nicht danach; `zwoelf_monate_ausschluss` ist nur ein Zahlenbeispiel (Strafe über drei
  Monate, nicht getilgt) und sagt über Vorsatz oder Fahrlässigkeit nichts. Ob eine fahrlässige oder eine
  nicht rechtskräftige Verurteilung gemeint ist, ist eine offene Auslegungsfrage, die das Modell nicht
  entscheidet. `false` heißt nur ‚nicht nach Z 1 ausgeschlossen‘; Z 2 und Z 3 sind nicht modelliert.
* **Grenzen beidseitig (`drei_monate_kein_ausschluss`, `drei_monate_ein_tag_ausschluss`,
  `_180_kein_ausschluss`, `_181_ausschluss`):** Genau drei Monate und genau 180 Tagessätze schließen
  nicht aus; schon drei Monate und ein Tag oder 181 Tagessätze schließen aus.
* **Berechtigung nach Anzeige (`berechtigtNachAbs1`):** Eine vollständige Anzeige berechtigt (§ 7 Abs 1).
  Die Bezirksverwaltungsbehörde hat „im Fall der Nichterfüllung die Erteilung von Tanzunterricht binnen
  vier Monaten nach Erhalt der vollständigen Anzeige mit Bescheid zu untersagen“ (Abs 2). Was eine
  spätere Untersagung bewirkt, sagt der Text nicht; das Modell hat dafür den Ausgang `offen`
  (`spaete_untersagung_offen`), anders als das Wiener Gesetz, das die Befugnis an das Ausbleiben der
  Untersagung binnen eines Monats knüpft. `berechtigtNachAbs1` kennt den Ausschluss nach § 5 nicht und
  kann deshalb `ja` liefern, obwohl er feststeht; die praktische Antwort gibt `berechtigtW`
  (`ausschluss_schlaegt_berechtigung`: steht der Ausschluss nach Z 1 fest, ist das Ergebnis `nein`).
* **Kinder im Fortbetrieb bis 24 (`fortbetriebAlterErfuellt`, `kind_23_fortbetrieb`, `kind_24_kein_fortbetrieb`):**
  Das Modell zählt vollendete Jahre: Bei 23 vollendeten Jahren läuft das 24. Lebensjahr noch, bei 24
  vollendeten Jahren ist es vorbei. Anders als im Wiener Recht gilt die Regel auch für Enkel (§ 15 Abs 1 Z 3).

**Annahmen und Lesarten:**
* *Annahme (Freiheitsstrafe):* Die Freiheitsstrafe geht in ganzen Monaten und überzähligen Tagen ein
  (`Strafe.freiheit monate tage`, Tage unter einem Monat, höchstens 27). „Drei Monate übersteigend“
  heißt: mehr als drei Monate, oder genau drei Monate und mindestens ein Tag. Strafen in Wochen oder
  Jahren sind vorher umzurechnen.
* *Lesart (Verurteilung):* Der Wortlaut sagt „verurteilt“ ohne Rechtskraft und ohne Vorsatz. Das Modell
  nimmt die Verurteilung als Tatsache, die die Behörde festgestellt hat, und hat dafür kein Feld für
  Rechtskraft oder Vorsatz: Der Befund `zwoelf_monate_ausschluss` ist ein Zahlenbeispiel und sagt über
  Fahrlässigkeit nichts. Ein Unterschied zur Lesart „nur rechtskräftig“ ist nicht gezeigt.
* *Lesart (Altersgrenze):* „bis zur Vollendung des 24. Lebensjahres“ ist auf alle genannten Gruppen
  (Kinder, Wahlkinder, Enkel, Kinder der Wahlkinder) bezogen; der Satzbau lässt auch den Bezug nur auf
  die letzte Gruppe zu. Die Lesart ist nicht als Eingabe geführt.
* *Annahme (Tage):* Die Normalform „Tage unter einem Monat“ erzwingt der Typ nicht; `freiheit 2 40` wäre
  nicht normalisiert und wird von `strafeUebersteigt` als „nicht über drei Monate“ gewertet.
* *Lesart (späte Untersagung):* Ob eine Untersagung nach den vier Monaten wirkungslos ist, sagt § 7
  Abs 2 nicht; § 5 („darf nicht erteilt werden“) gilt unabhängig davon. Das Modell entscheidet das nicht
  (`offen`).
* *Fristen:* Die Fristen der §§ 7 Abs 2, 9 Abs 5 und 14 Abs 1 sind nicht von Hand gerechnet. Das Modell
  nimmt als Eingabe, ob binnen der Frist untersagt wurde; Fristende nach `Grundlagen.Fristende` ist nicht
  modelliert. §§ 9 Abs 5 und 14 Abs 1 sind nur zitiert (Folge der Fristversäumnis nicht modelliert).
* *Rechtsprechung:* Gezeigt wurden 4 von 9 Vwgh-Treffern zu „Tanzschule“; die gezeigten betreffen andere
  Gesetze, die übrigen 5 sind nicht geprüft. Keine Abfrage des LVwG Steiermark.
* *Tatsachen als Eingabe:* Verurteilung, Strafe und Tilgung sind Eingaben.

## Nicht modelliert

Nur die Stellen sind genannt; der Text dieser Bestimmungen ist, soweit nicht oben zitiert oder unten als gelesen genannt, nicht ausgewertet und
nichts über ihren Inhalt behauptet: § 1, § 2, §§ 3, 4, § 5 Abs 1 Z 2 und Z 3 und Abs 2 und 3, § 5 Abs 1 Z 1
Satz 2 („Bei Geldstrafen, die nicht in Tagessätzen bemessen sind, ist die Ersatzfreiheitsstrafe maßgebend.“,
`LST40016826`), § 6, § 7 Abs 2 im Übrigen, §§ 8, 9 (auch die Frist des Abs 5), §§ 10 bis 13, § 14 (Frist von sechs
Monaten und Abs 2), § 15 Abs 1 Z 1, 2, 4, 5 und Abs 2 bis 5, §§ 16 bis 23, § 24 (der Höchstbetrag 2 200 Euro ist
nur zitiert) und §§ 25, 26.

Gelesen (Gesamtfassung vom 20. Dezember 2026) und ohne Einfluss auf die modellierten Stellen: § 26 (frühere Bewilligungen gelten als
Berechtigung), § 26a (Bezeichnungen), § 27 und § 27a (Inkrafttreten 24. Juni 2014, Novelle LGBl. Nr. 136/2016 zu §§ 12, 19, 25), § 28
(Außerkrafttreten des Gesetzes von 2000).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 15 Steiermärkisches Tanzschulgesetz 2014 (§§ 9, 14, 24 zitiert) | `ausschlussNachZ1`, `berechtigtNachAbs1`, `getilgt_nie_ausschluss`

open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.StmkTanzG.Bewilligung

/-- Strafe aus einer Verurteilung nach § 5 Abs 1 Z 1: Freiheitsstrafe in ganzen Monaten und
    überzähligen Tagen (unter einem Monat) oder Geldstrafe in Tagessätzen. -/
inductive Strafe where
  | freiheit (monate tage : Nat)
  | geld (tagessaetze : Nat)
  deriving DecidableEq, Repr

/-- Eine Verurteilung nach § 5 Abs 1 Z 1. Alle Felder sind Tatsachen aus den Eingaben. -/
structure Verurteilung where
  /-- Die Verurteilung ist getilgt (`true`) oder nicht getilgt (`false`) (§ 5 Abs 1 Z 1). -/
  getilgt : Bool
  /-- Die verhängte Strafe. -/
  strafe : Strafe
  deriving Repr

/-- § 5 Abs 1 Z 1: ‚drei Monate übersteigende Freiheitsstrafe‘ (mehr als drei Monate, oder genau drei
    Monate und mindestens ein Tag) oder „Geldstrafe von mehr als 180 Tagessätzen“. -/
def strafeUebersteigt : Strafe → Bool
  | .freiheit monate tage => decide (3 < monate ∨ (monate = 3 ∧ 0 < tage))
  | .geld tagessaetze => decide (180 < tagessaetze)

/-- § 5 Abs 1 Z 1: Tanzunterricht darf nicht erteilt werden, wenn die Verurteilung nicht getilgt ist und
    die Strafe über drei Monate Freiheit oder über 180 Tagessätze Geld liegt. Ein Vorsatzerfordernis
    steht im Wortlaut nicht. `false` heißt nur ‚nicht nach Z 1 ausgeschlossen‘ (Z 2 und Z 3 sind nicht
    modelliert). -/
def ausschlussNachZ1 (v : Verurteilung) : Bool :=
  !v.getilgt && strafeUebersteigt v.strafe

/-- Ob und wann die Bezirksverwaltungsbehörde nach § 7 Abs 2 untersagt hat (Tatsache). -/
inductive Untersagung where
  /-- Keine Untersagung ergangen. -/
  | keine
  /-- Untersagt binnen vier Monaten nach Erhalt der vollständigen Anzeige. -/
  | binnenFrist
  /-- Untersagt erst nach den vier Monaten. -/
  | nachFrist
  /-- Noch nicht entschieden, ob und wann untersagt wurde. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2: Berechtigung nach vollständiger Anzeige. Wurde binnen vier Monaten nach Erhalt der
    vollständigen Anzeige untersagt, besteht die Berechtigung nicht (`nein`); wurde nicht untersagt,
    berechtigt die vollständige Anzeige (`ja`). Eine spätere Untersagung: Der Text sagt nicht, ob sie
    wirkt (Lesart, `offen`). Ohne vollständige Anzeige sagt Abs 1 nichts (`offen`). Ob die Frist
    eingehalten ist, ist Eingabe; das Fristende ist nicht gerechnet. -/
def berechtigtNachAbs1 (vollstaendig : Bool) : Untersagung → Wertung
  | .binnenFrist => .nein
  | .keine => if vollstaendig then .ja else .offen
  | .nachFrist => .offen
  | .unbekannt => .offen

/-- Praktische Antwort auf „darf ich unterrichten?“: Ein Ausschluss nach § 5 Abs 1 Z 1 ‚darf nicht erteilt
    werden‘ geht der Berechtigung nach § 7 Abs 1 vor (Feststehendes schlägt offen); sonst gilt
    `berechtigtNachAbs1`. Ein offener Ausschluss lässt `ja` zu `offen` werden. -/
def berechtigtW (ausschluss : Wertung) (vollstaendig : Bool) (u : Untersagung) : Wertung :=
  Wertung.und (Wertung.nicht ausschluss) (berechtigtNachAbs1 vollstaendig u)

/-- § 15 Abs 1 Z 3: Kinder und Enkel können bis zur Vollendung des 24. Lebensjahres fortführen
    (nur das Alter). -/
def fortbetriebAlterErfuellt (alter : Nat) : Bool := decide (alter < 24)

/-! ## Beispiele und Sätze -/

/-- Eine Verurteilung mit der angegebenen Freiheitsstrafe, nicht getilgt. -/
def freiheitsFall (monate tage : Nat) : Verurteilung :=
  { getilgt := false, strafe := .freiheit monate tage }

/-- Eine Verurteilung mit der angegebenen Geldstrafe, nicht getilgt. -/
def geldFall (tagessaetze : Nat) : Verurteilung := { getilgt := false, strafe := .geld tagessaetze }

/-- Befund: Genau drei Monate schließen nicht aus, drei Monate und ein Tag schon. -/
theorem drei_monate_kein_ausschluss : ausschlussNachZ1 (freiheitsFall 3 0) = false := by decide

theorem drei_monate_ein_tag_ausschluss : ausschlussNachZ1 (freiheitsFall 3 1) = true := by decide

theorem vier_monate_ausschluss : ausschlussNachZ1 (freiheitsFall 4 0) = true := by decide

/-- Befund: Genau 180 Tagessätze schließen nicht aus, 181 schon. -/
theorem _180_kein_ausschluss : ausschlussNachZ1 (geldFall 180) = false := by decide

theorem _181_ausschluss : ausschlussNachZ1 (geldFall 181) = true := by decide

/-- Zahlenbeispiel: zwölf Monate Freiheitsstrafe, nicht getilgt, schließen nach Z 1 aus. Das Modell hat
    kein Feld für Vorsatz oder Rechtskraft; der Satz sagt darüber nichts (der Wortlaut nennt beides nicht,
    anders als § 4 Abs 1 Z 1 des Wiener Tanzschulgesetzes 1996). -/
theorem zwoelf_monate_ausschluss : ausschlussNachZ1 { getilgt := false, strafe := .freiheit 12 0 } = true := by
  decide

/-- Befund: Eine getilgte Verurteilung schließt nicht aus. -/
theorem getilgt_kein_ausschluss : ausschlussNachZ1 { getilgt := true, strafe := .geld 200 } = false := by
  decide

/-- Befund (allgemein): Eine getilgte Verurteilung schließt nach Z 1 nie aus, bei jeder Strafe. -/
theorem getilgt_nie_ausschluss (v : Verurteilung) (h : v.getilgt = true) : ausschlussNachZ1 v = false := by
  simp [ausschlussNachZ1, h]

/-- Wurde binnen vier Monaten untersagt, besteht die Berechtigung nicht (entfaltet die Definition). -/
theorem untersagung_binnen_vier_monaten : berechtigtNachAbs1 true .binnenFrist = .nein := by decide

/-- Ohne Untersagung und mit vollständiger Anzeige ist die Berechtigung erteilt (entfaltet die Definition). -/
theorem ohne_untersagung_berechtigt : berechtigtNachAbs1 true .keine = .ja := by decide

/-- Befund: Ob eine Untersagung nach den vier Monaten die Berechtigung beendet, sagt der Text nicht;
    das Ergebnis ist `offen`. Auch wenn unbekannt ist, ob untersagt wurde, bleibt es `offen` (entfaltet die Definition). -/
theorem spaete_untersagung_offen :
    berechtigtNachAbs1 true .nachFrist = .offen ∧ berechtigtNachAbs1 true .unbekannt = .offen := by decide

/-- Ohne vollständige Anzeige sagt § 7 Abs 1 nichts, auch wenn nicht untersagt wurde (entfaltet die Definition). -/
theorem unvollstaendig_ohne_untersagung_offen : berechtigtNachAbs1 false .keine = .offen := by decide

/-- Befund: Steht der Ausschluss nach Z 1 fest, ist trotz vollständiger Anzeige ohne Untersagung die
    praktische Antwort `nein`; bei offenem Ausschluss `offen`. -/
theorem ausschluss_schlaegt_berechtigung :
    berechtigtW (.ofBool (ausschlussNachZ1 (freiheitsFall 4 0))) true .keine = .nein ∧
    berechtigtNachAbs1 true .keine = .ja ∧
    berechtigtW .offen true .keine = .offen := by decide

/-- Befund: Bei 23 vollendeten Jahren gilt der Fortbetrieb noch, bei 24 nicht mehr. -/
theorem kind_23_fortbetrieb : fortbetriebAlterErfuellt 23 = true := by decide

theorem kind_24_kein_fortbetrieb : fortbetriebAlterErfuellt 24 = false := by decide

end AustrianLawLean.StmkTanzG.Bewilligung

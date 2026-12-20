import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Tanzschulgesetz 2010: Vertrauenswürdigkeit, fachliche Eignung, Berechtigung (§§ 3, 4, 7; § 10 nur zitiert)

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000606, Fassung vom 14. Dezember 2026
(LGBl. Nr. 30/2010 in der Fassung LGBl. Nr. 59/2024). Die zitierten Bestimmungen stammen aus dieser
Fassung.

Zitate (Dokumentnummern `LOO…`):
* **§ 4 Abs 1** (`LOO40025129`, Auszug): „Personen, die wegen einer Tat vorbestraft sind, die sie aus
  Gewinnsucht begangen haben oder mit der sie die Sittlichkeit verletzt haben, sind von der Erteilung
  von Tanzunterricht jedenfalls ausgeschlossen, solang wie diese Verurteilungen in der beschränkten
  Auskunft gemäß § 6 Tilgungsgesetz 1972 ersichtlich sind.“
* **§ 3 Abs 1** (`LOO40017968`, Auszug): „Der Nachweis der fachlichen Eignung ist durch die Vorlage von
  Zeugnissen über eine mindestens dreijährige berufsmäßige Verwendung an einer erwerbsmäßig betriebenen
  Tanzschule … zu erbringen.“
* **§ 7 Abs 1** (`LOO40013397`): „Bei Vorliegen einer gemäß § 2 vollständigen Anzeige ist die oder der
  Anzeigende berechtigt, Tanzunterricht in der angezeigten Form zu erteilen.“
* **§ 7 Abs 2** (`LOO40013397`, Auszug): „Bei Zweifeln über die Erfüllung der in den §§ 3 bis 6 genannten
  Voraussetzungen hat die Landesregierung Überprüfungen durchzuführen und im Fall der Nichterfüllung die
  Erteilung von Tanzunterricht mit Bescheid zu untersagen.“
* **§ 10 Abs 1** (`LOO40010425`, Auszug): „… durch die erbberechtigten minderjährigen Nachkommen bis zur
  erreichten Großjährigkeit auf Grund einer innerhalb von zwei Monaten bei der Landesregierung zu
  erstattenden Anzeige weiter ausgeübt werden, wenn gleichzeitig eine Stellvertreterin bzw. ein
  Stellvertreter gemäß § 9 Abs. 2 bestellt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Tanzschule" --gericht Vwgh` (9 Treffer, davon 4 gezeigt; die
gezeigten betreffen andere Gesetze; die übrigen 5 wurden nicht geprüft). Keine Entscheidung zu § 3, § 4
oder § 7 des Oö. Tanzschulgesetzes 2010 in den gezeigten Treffern. Keine Abfrage des LVwG Oberösterreich. Die Modelle sind aus dem Wortlaut gebildet.

## Befunde

* **Berechtigung nach vollständiger Anzeige (`berechtigtNachAbs1`):** Eine vollständige Anzeige berechtigt
  (§ 7 Abs 1). Eine Untersagung nach § 7 Abs 2 setzt voraus, dass die Landesregierung nach Überprüfung
  die Nichterfüllung feststellt; bloße Zweifel genügen dafür nicht. Daneben kennt § 4 Abs 1 Satz 2 einen
  eigenen Untersagungsgrund, der keine Feststellung nach § 7 Abs 2 verlangt (nicht modelliert). § 7 Abs 2
  nennt für die Untersagung keine Frist, anders als das Wiener Tanzschulgesetz (§ 2 Abs 1, ein Monat).
  Auch die übrigen Bestimmungen nennen für die Untersagung keine Frist (Gesamtfassung vom 20. Dezember 2026: die Wörter ‚Frist‘ und
  ‚binnen‘ kommen nicht vor). Das Modell hat keine Zeitachse, und `untersagt_nicht_berechtigt_beispiel` zeigt nur den Einzelfall.
  `berechtigtNachAbs1` kennt den Ausschluss nach § 4 Abs 1 Satz 1 nicht und kann `ja` liefern, obwohl er
  feststeht; die praktische Antwort gibt `berechtigtW` (`ausschluss_schlaegt_berechtigung`).
* **Ausschluss nach § 4 Abs 1 Satz 1 nur über die beschränkte Auskunft (`ausschlussNachSatz1`):**
  Gewinnsucht- oder Sittlichkeitsdelikte schließen aus, solange die Verurteilung in der beschränkten
  Auskunft steht. Ob die Tat „aus Gewinnsucht“ begangen wurde oder „die Sittlichkeit verletzt“, sind
  unbestimmte Rechtsbegriffe und Eingaben der Art `Wertung`; offen bleibt das Ergebnis, solange keines
  der beiden Merkmale feststeht (`gewinnsucht_offen`). Dieselbe Tat ohne beide Merkmale schließt nach
  Satz 1 nicht aus (`andere_tat_kein_ausschluss`). Steht die Verurteilung nicht mehr in der beschränkten
  Auskunft, schließt auch die Gewinnsuchtstat nicht aus (`nicht_in_auskunft_kein_ausschluss`); Tilgung
  und Auskunft sind nicht dasselbe (§ 6 Tilgungsgesetz 1972 ist nicht modelliert). Satz 2 ist nicht
  modelliert; ein Ergebnis `nein` heißt deshalb nur ‚nicht nach Satz 1 ausgeschlossen‘.
* **Dreijährige Verwendung (`dreiJahreVerwendung`, `verwendung_drei_jahre`):** Mit drei Jahren ist nur
  der Teil „mindestens dreijährige berufsmäßige Verwendung“ des Nachweises nach § 3 Abs 1 Satz 1 erfüllt,
  mit zwei nicht. Der übrige Nachweis (Kenntnisse im Gesellschafts- und Volkstanz, Prüfung nach den
  Sätzen 2 und 3) ist nicht modelliert, ebenso die Nachsicht nach § 3 Abs 2.

**Annahmen und Lesarten:**
* *Tatsachen und Wertungen als Eingabe:* Der Eintrag in der beschränkten Auskunft ist eine Tatsache;
  Gewinnsucht und Sittlichkeitsverletzung sind Wertungen mit Voreinstellung `.offen`. Die Prüfung der
  Auskunft nach § 4 Abs 2 (Datenverarbeitung) ist nicht modelliert.
* *Fristen:* § 10 Abs 1 nennt eine Anzeige „innerhalb von zwei Monaten“, ohne zu sagen, wann die Frist
  beginnt (nach dem Tod?) und was bei Verspätung folgt. Das ist nicht modelliert und nicht von Hand
  gerechnet.

## Nicht modelliert

Nur die Stellen sind genannt; der Text dieser Bestimmungen ist, soweit nicht oben zitiert oder unten als gelesen genannt, nicht ausgewertet und
nichts über ihren Inhalt behauptet: § 1, § 2, § 3 Abs 1 Sätze 2 und 3 und Abs 2, § 4 Abs 1 Satz 2 („Ebenso
ist die Erteilung von Unterricht zu untersagen, wenn gegen die bzw. den Anzeigenden Tatsachen vorliegen, welche
die Annahme rechtfertigen, dass der Betrieb zur Förderung des verbotenen Spiels, der Hehlerei, der
Unsittlichkeit oder der Trunksucht missbraucht werden würde.“, `LOO40025129`) und Abs 2, §§ 5, 6, § 7 Abs 3,
§§ 8, 9, § 10 Abs 1 (im Übrigen) und Abs 2, §§ 11 bis 14.

Gelesen (Gesamtfassung vom 20. Dezember 2026) und ohne Einfluss auf die modellierten Stellen: § 1 (Anzeigepflicht für die erwerbsmäßige
Erteilung, Formen des Unterrichts), § 2 (was der Anzeige beizulegen ist; darauf verweist „gemäß § 2 vollständig“, im Modell die Eingabe
`vollstaendig`), § 14 (Übergang: frühere Bewilligungen gelten als Berechtigungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 7 Oö. Tanzschulgesetz 2010 (§ 10 zitiert) | `berechtigtNachAbs1`, `ausschlussNachSatz1`, `nicht_in_auskunft_nie_ausschluss`

open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.OoeTanzG.Bewilligung

/-- Berechtigung nach § 7 Abs 1 und 2: Eine vollständige Anzeige berechtigt, bis die Landesregierung
    die Erteilung mit Bescheid untersagt. Die Untersagung kennt keine Frist. `untersagt` ist eine
    Tatsache (ein Bescheid liegt vor), keine Voreinstellung. Ohne vollständige Anzeige sagt Abs 1
    nichts (`offen`). -/
def berechtigtNachAbs1 (vollstaendig untersagt : Bool) : Wertung :=
  if untersagt then .nein else if vollstaendig then .ja else .offen

/-- Tatsachen und Wertungen einer Vorstrafe für § 4 Abs 1 Satz 1. Beide Merkmale sind unbestimmte
    Rechtsbegriffe. -/
structure Tat where
  /-- „aus Gewinnsucht begangen“ (Wertung). -/
  gewinnsucht : Wertung := .offen
  /-- „die Sittlichkeit verletzt“ (Wertung). -/
  sittlichkeit : Wertung := .offen
  deriving Repr

/-- § 4 Abs 1 Satz 1: Ausgeschlossen ist, wer wegen einer Tat aus Gewinnsucht oder mit Verletzung der
    Sittlichkeit vorbestraft ist, solange die Verurteilung in der beschränkten Auskunft steht. Steht
    sie dort nicht (mehr), ist niemand nach Satz 1 ausgeschlossen. `nein` heißt nur ‚nicht nach Satz 1
    ausgeschlossen‘ (Satz 2 ist nicht modelliert). -/
def ausschlussNachSatz1 (t : Tat) (inBeschraenkterAuskunft : Bool) : Wertung :=
  Wertung.und (Wertung.oder t.gewinnsucht t.sittlichkeit) (Wertung.ofBool inBeschraenkterAuskunft)

/-- § 3 Abs 1 Satz 1, Teil „mindestens dreijährige berufsmäßige Verwendung“: mindestens drei Jahre
    (nur dieser Teil des Nachweises). -/
def dreiJahreVerwendung (jahre : Nat) : Bool := decide (3 ≤ jahre)

/-- Praktische Antwort auf „darf ich unterrichten?“: Ein Ausschluss nach § 4 Abs 1 Satz 1 („jedenfalls
    ausgeschlossen“) geht der Berechtigung nach § 7 Abs 1 vor (Feststehendes schlägt offen); ein offener
    Ausschluss lässt `ja` zu `offen` werden. -/
def berechtigtW (ausschluss : Wertung) (vollstaendig untersagt : Bool) : Wertung :=
  Wertung.und (Wertung.nicht ausschluss) (berechtigtNachAbs1 vollstaendig untersagt)

/-! ## Beispiele und Sätze -/

/-- Eine vollständige Anzeige ohne Untersagung berechtigt (entfaltet die Definition). -/
theorem vollstaendig_ohne_untersagung : berechtigtNachAbs1 true false = .ja := by decide

/-- Beispiel: Mit Bescheid besteht keine Berechtigung (Einzelfall; das Modell hat keine Zeitachse und sagt
    nichts darüber, wann oder ob die Untersagung zulässig ist). -/
theorem untersagt_nicht_berechtigt_beispiel : berechtigtNachAbs1 true true = .nein := by decide

/-- Ohne vollständige Anzeige und ohne Untersagung sagt § 7 Abs 1 nichts (entfaltet die Definition). -/
theorem unvollstaendig_ohne_untersagung_offen : berechtigtNachAbs1 false false = .offen := by decide

/-- Befund (allgemein): Ist untersagt, besteht keine Berechtigung, ob die Anzeige vollständig war oder nicht. -/
theorem untersagt_nie_berechtigt (v : Bool) : berechtigtNachAbs1 v true = .nein := by
  cases v <;> rfl

/-- Befund: Steht der Ausschluss nach Satz 1 fest, ist trotz vollständiger Anzeige ohne Bescheid die
    praktische Antwort `nein`, bei offenem Ausschluss `offen`. -/
theorem ausschluss_schlaegt_berechtigung :
    berechtigtW (ausschlussNachSatz1 { gewinnsucht := .ja, sittlichkeit := .nein } true) true false = .nein ∧
    berechtigtNachAbs1 true false = .ja ∧
    berechtigtW .offen true false = .offen := by decide

/-- Gewinnsuchtdelikt, solange es in der beschränkten Auskunft steht, schließt aus (Beispiel). -/
theorem gewinnsucht_ausschluss :
    ausschlussNachSatz1 { gewinnsucht := .ja, sittlichkeit := .nein } true = .ja := by decide

/-- Sittlichkeitsdelikt, solange es in der beschränkten Auskunft steht, schließt aus (Beispiel). -/
theorem sittlichkeit_ausschluss :
    ausschlussNachSatz1 { gewinnsucht := .nein, sittlichkeit := .ja } true = .ja := by decide

/-- Befund: Eine andere Tat (weder Gewinnsucht noch Sittlichkeit) schließt nach Satz 1 nicht aus, auch
    wenn sie in der Auskunft steht. -/
theorem andere_tat_kein_ausschluss :
    ausschlussNachSatz1 { gewinnsucht := .nein, sittlichkeit := .nein } true = .nein := by decide

/-- Befund: Ist die Gewinnsucht nicht entschieden und kein anderes Merkmal gegeben, ist das Ergebnis offen. -/
theorem gewinnsucht_offen :
    ausschlussNachSatz1 { gewinnsucht := .offen, sittlichkeit := .nein } true = .offen := by decide

/-- Befund: Steht die Verurteilung nicht mehr in der beschränkten Auskunft, schließt auch die
    Gewinnsuchtstat nicht aus. -/
theorem nicht_in_auskunft_kein_ausschluss :
    ausschlussNachSatz1 { gewinnsucht := .ja, sittlichkeit := .ja } false = .nein := by decide

/-- Befund (allgemein): Steht die Verurteilung nicht in der beschränkten Auskunft, ist niemand nach
    Satz 1 ausgeschlossen, auch bei offenen Wertungen. -/
theorem nicht_in_auskunft_nie_ausschluss (t : Tat) : ausschlussNachSatz1 t false = .nein := by
  unfold ausschlussNachSatz1
  cases t.gewinnsucht <;> cases t.sittlichkeit <;> rfl

/-- Drei Jahre Verwendung genügen für diesen Teil des Nachweises, zwei nicht (Grenze). -/
theorem verwendung_drei_jahre : dreiJahreVerwendung 3 = true := by decide

theorem verwendung_zwei_jahre : dreiJahreVerwendung 2 = false := by decide

end AustrianLawLean.OoeTanzG.Bewilligung

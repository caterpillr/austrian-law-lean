import AustrianLawLean.Grundlagen.Wertung

/-!
# Seehandel: Schiffsbesatzung, segelfertiges Schiff und europäische Häfen (§§ 481 bis 483 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 481 (`NOR12022012`), § 482 (`NOR12022013`), § 483 (`NOR12022014`).

Fünftes Buch ‚Seehandel‘, Erster Abschnitt ‚Allgemeine Vorschriften‘. Der RIS-Text der §§ 481 bis 483 trägt keinen Aufhebungsvermerk (Inkrafttreten laut RIS: §§ 481 und 482 am 1. 3. 1939, § 483 am 1. 8. 1990). **Geltung (RIS, 17. 12. 2026):** Das Fünfte Buch steht im RIS in der geltenden Fassung des UGB ohne Außerkrafttretensdatum und wurde zuletzt 2005 vom Gesetzgeber geändert (HaRÄG, BGBl. I Nr. 120/2005: § 486a neu, §§ 489 bis 510 aufgehoben, § 906 Abs 14 und 19 UGB); davor 1990 (Inkrafttreten 1. 8. 1990 bei § 474, § 479 und § 483). Als aufgehoben vermerkt ist nur § 474 (‚Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940‘); bei § 521 und § 566 Abs 2 steht der Vermerk ‚derogiert, zur Gesetzgebung ist nur der Bundesgesetzgeber zuständig (Art. 10 Abs. 1 Z 6 und 9 B-VG)‘; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen. Das Buch ist damit formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w; die RIS-Konsolidierung ist nicht authentisch, und der Text von dRGBl. I S 1609/1940 und die Materialien zum HaRÄG sind nicht gelesen. Das Modell rechnet nach dem RIS-Text. Modelliert ist, wer zur Schiffsbesatzung gehört (§ 481), dass ein segelfertiges Schiff nicht zwangsversteigert und nicht mit Arrest belegt werden darf, außer für eine Schuld, die für die bevorstehende Reise eingegangen wurde (§ 482), und welche Häfen als europäisch gelten (§ 483). Wo der Text schweigt, ist das Ergebnis `offen`, nie `nein`; „nein“ steht nur, wo der Text es ausdrücklich so bestimmt (die Ausnahme des § 482 Abs 2).

Zitate:
* **§ 481 UGB:**
  * § 481: „Zur Schiffsbesatzung werden gerechnet der Schiffer, die Schiffsoffiziere, die Schiffsmannschaft sowie alle übrigen auf dem Schiffe angestellten Personen.“
* **§ 482 UGB:**
  * § 482 Abs 1 Satz 1: „Die Zwangsversteigerung eines Schiffes im Wege der Zwangsvollstreckung darf nicht angeordnet werden, wenn das Schiff zum Abgehen fertig (segelfertig) ist.“
  * § 482 Abs 1 Satz 2: „Auch darf ein segelfertiges Schiff nicht mit Arrest belegt werden.“
  * § 482 Abs 2: „Diese Vorschriften finden keine Anwendung, wenn die Schuld, wegen deren die Zwangsversteigerung oder der Arrest stattfinden soll, zum Behufe der bevorstehenden Reise eingegangen ist.“
* **§ 483 UGB:**
  * § 483: „Wenn in diesem fünften Buche die europäischen Häfen den außereuropäischen Häfen entgegengesetzt werden, so sind unter den ersteren sämtliche Häfen des Mittelländischen, Schwarzen und Asowschen Meeres als mitbegriffen anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 481, § 482 und § 483 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §481“ usw. ist im RIS nichts verzeichnet).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 481 zählt auf („der Schiffer, die Schiffsoffiziere, die Schiffsmannschaft sowie alle übrigen auf dem Schiffe angestellten Personen“); ob andere Personen an Bord (etwa Passagiere) zur Besatzung gehören, sagt der Text nicht (`offen`, nicht `nein`).
* § 482 Abs 1 nennt „zum Abgehen fertig (segelfertig)“ und verbietet nur für diese Schiffe. Ob bei einem nicht segelfertigen Schiff Zwangsversteigerung oder Arrest zulässig ist, sagt § 482 nicht: Das Modell rechnet `offen`, nicht „erlaubt“. Abs 2 nennt als Ausnahme die Schuld, die „zum Behufe der bevorstehenden Reise eingegangen ist“; ob eine Schuld dazugehört, ist eine Wertung als Eingabe. Andere Maßnahmen als die zwei genannten (etwa Pfändung) regelt § 482 nicht (`offen`).
* § 483 sagt „in diesem fünften Buche“: Die Gleichstellung der drei Meere mit den europäischen Häfen gilt nach dem Wortlaut nur für dieses Buch; andere Gesetze sind nicht betroffen. Welche Häfen außerhalb dieser drei Meere als europäisch gelten, sagt § 483 nicht; das Modell nimmt die gewöhnliche Einordnung als Eingabe.

## Befunde

* **Besatzung (`besatzung_gdw`, `besatzung_beispiele`):** Zur Schiffsbesatzung gehören die vier genannten Gruppen; alle anderen sind damit nicht ausgeschlossen, der Text sagt nichts (`offen`).
* **Segelfertiges Schiff (`verbot_gdw`, `verbot_nicht_segelfertig_offen`, `verbot_arrest_wie_versteigerung`, `verbot_beispiele`):** Bei einem segelfertigen Schiff sind Zwangsversteigerung und Arrest verboten, es sei denn, die Schuld wurde für die bevorstehende Reise eingegangen; dann gilt das Verbot nicht. Ohne Segelfertigkeit sagt § 482 nichts.
* **Europäische Häfen (`meere_europaeisch`, `andere_haefen_wie_eingabe`, `haefen_beispiele`):** Die Häfen des Mittelländischen, Schwarzen und Asowschen Meeres gelten als europäisch, für das Fünfte Buch; für andere Häfen bleibt es bei der gewöhnlichen Einordnung.

**Annahmen:**
* Tatsachen (Segelfertigkeit, Art der Person, Meer) sind Eingaben; die Schuld für die bevorstehende Reise ist eine Wertung mit Voreinstellung `offen`.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf (formell geltend, selten angewendet).

## Nicht modelliert

* Die Anordnung der Zwangsversteigerung und des Arrests im Einzelnen (Verfahren, Zuständigkeit), der Begriff der Segelfertigkeit über die Eingabe hinaus und die Rechtsfolgen einer verbotswidrigen Anordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 481 bis 483 UGB (Seehandel: Schiffsbesatzung, kein Zwangsverkauf und kein Arrest bei segelfertigem Schiff außer für die Reise, Mittelmeer, Schwarzes und Asowsches Meer gelten als europäisch) | `besatzung_gdw`, `verbot_gdw`, `verbot_nicht_segelfertig_offen`, `verbot_arrest_wie_versteigerung`, `meere_europaeisch`, `andere_haefen_wie_eingabe`

namespace AustrianLawLean.UGB.BesatzungSegelfertigkeitHaefen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 481: Schiffsbesatzung -/

/-- Eine Person, deren Zugehörigkeit zur Schiffsbesatzung geprüft wird. -/
inductive Person where
  | schiffer
  | schiffsoffizier
  | schiffsmannschaft
  /-- Sonstige auf dem Schiffe angestellte Person. -/
  | uebrigeAngestellte
  /-- Jede andere Person an Bord (etwa Passagiere): § 481 sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 481: Zur Schiffsbesatzung werden gerechnet der Schiffer, die Schiffsoffiziere, die Schiffsmannschaft sowie alle übrigen auf dem Schiffe angestellten Personen: Diese gehören dazu (`ja`); für andere sagt § 481 nichts (`offen`).
    @key p481/t1 -/
def gehoertZurBesatzung (p : Person) : Wertung :=
  match p with
  | .andere => .offen
  | _ => .ja

/-- **Befund (§ 481):** Die vier genannten Gruppen gehören zur Besatzung; für alle anderen bleibt es offen (nie `nein`). -/
theorem besatzung_gdw (p : Person) :
    (gehoertZurBesatzung p = .ja ↔ p ≠ .andere) ∧ gehoertZurBesatzung p ≠ .nein := by
  cases p <;> simp [gehoertZurBesatzung]

theorem besatzung_beispiele :
    gehoertZurBesatzung .schiffer = .ja ∧ gehoertZurBesatzung .schiffsoffizier = .ja ∧
    gehoertZurBesatzung .schiffsmannschaft = .ja ∧ gehoertZurBesatzung .uebrigeAngestellte = .ja ∧
    gehoertZurBesatzung .andere = .offen := by decide

/-! ## § 482: Segelfertiges Schiff -/

/-- Die Maßnahme gegen das Schiff. -/
inductive Massnahme where
  | zwangsversteigerung
  | arrest
  /-- Jede andere Maßnahme: § 482 sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 482 Abs 1 und 2: Die Zwangsversteigerung eines Schiffes im Wege der Zwangsvollstreckung darf nicht angeordnet, ein segelfertiges Schiff nicht mit Arrest belegt werden (`ja`: verboten); diese Vorschriften finden keine Anwendung, wenn die Schuld zum Behufe der bevorstehenden Reise eingegangen ist (`nein`: § 482 verbietet nicht); bei einem nicht segelfertigen Schiff und bei anderen Maßnahmen sagt § 482 nichts (`offen`); ist offen, ob die Schuld für die Reise eingegangen wurde, bleibt es offen.
    @key p482/abs1/satz1, p482/abs1/satz2, p482/abs2 -/
def verbotenNach482 (m : Massnahme) (segelfertig : Bool) (schuldFuerBevorstehendeReise : Wertung := .offen) : Wertung :=
  match m with
  | .andere => .offen
  | _ => if segelfertig then Wertung.nicht schuldFuerBevorstehendeReise else .offen

/-- **Befund (§ 482):** Bei Zwangsversteigerung oder Arrest eines segelfertigen Schiffes ist die Maßnahme feststehend verboten, wenn die Schuld nicht für die bevorstehende Reise eingegangen ist; ist sie es, gilt das Verbot feststehend nicht. -/
theorem verbot_gdw (m : Massnahme) (hm : m ≠ .andere) (s : Wertung) :
    (verbotenNach482 m true s = .ja ↔ s = .nein) ∧ (verbotenNach482 m true s = .nein ↔ s = .ja) := by
  cases m <;> cases s <;> simp_all [verbotenNach482, Wertung.nicht]

/-- **Befund (§ 482):** Ohne Segelfertigkeit sagt § 482 nichts. -/
theorem verbot_nicht_segelfertig_offen (m : Massnahme) (s : Wertung) : verbotenNach482 m false s = .offen := by
  cases m <;> simp [verbotenNach482]

/-- **Befund (§ 482):** Zwangsversteigerung und Arrest werden gleich behandelt. -/
theorem verbot_arrest_wie_versteigerung (f : Bool) (s : Wertung) :
    verbotenNach482 .arrest f s = verbotenNach482 .zwangsversteigerung f s := rfl

theorem verbot_beispiele :
    verbotenNach482 .zwangsversteigerung true .nein = .ja ∧ verbotenNach482 .arrest true .nein = .ja ∧
    verbotenNach482 .arrest true .ja = .nein ∧ verbotenNach482 .zwangsversteigerung true .offen = .offen ∧
    verbotenNach482 .zwangsversteigerung false .nein = .offen ∧ verbotenNach482 .andere true .nein = .offen := by decide

/-! ## § 483: Europäische Häfen -/

/-- Das Meer, an dem der Hafen liegt. -/
inductive Meer where
  | mittellaendisch
  | schwarz
  | asowsch
  /-- Jedes andere Meer. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 483: Wenn in diesem fünften Buche die europäischen Häfen den außereuropäischen Häfen entgegengesetzt werden, so sind unter den ersteren sämtliche Häfen des Mittelländischen, Schwarzen und Asowschen Meeres als mitbegriffen anzusehen: Diese Häfen gelten als europäisch (`ja`); für andere Häfen gilt die gewöhnliche Einordnung (Eingabe, Voreinstellung `offen`).
    @key p483/t1 -/
def europaeischerHafen (meer : Meer) (gewoehnlichEuropaeisch : Wertung := .offen) : Wertung :=
  match meer with
  | .anderes => gewoehnlichEuropaeisch
  | _ => .ja

/-- **Befund (§ 483):** Die Häfen der drei Meere gelten als europäisch, was auch immer die gewöhnliche Einordnung ist. -/
theorem meere_europaeisch (w : Wertung) :
    europaeischerHafen .mittellaendisch w = .ja ∧ europaeischerHafen .schwarz w = .ja ∧ europaeischerHafen .asowsch w = .ja := by
  simp [europaeischerHafen]

/-- **Befund (§ 483):** Für andere Häfen bleibt es bei der gewöhnlichen Einordnung. -/
theorem andere_haefen_wie_eingabe (w : Wertung) : europaeischerHafen .anderes w = w := rfl

theorem haefen_beispiele :
    europaeischerHafen .schwarz .nein = .ja ∧ europaeischerHafen .anderes .nein = .nein ∧
    europaeischerHafen .anderes .ja = .ja ∧ europaeischerHafen .anderes .offen = .offen := by decide

/-- Voreinstellungen (offen) als Gegenprobe zur Mutationsprüfung. -/
theorem voreinstellungen_offen :
    verbotenNach482 .arrest true = .offen ∧ verbotenNach482 .zwangsversteigerung true = .offen ∧ europaeischerHafen .anderes = .offen := by decide

end AustrianLawLean.UGB.BesatzungSegelfertigkeitHaefen

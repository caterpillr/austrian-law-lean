import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Vorvertrag und Verzicht auf Einwendungen (§§ 936, 937 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 936 (`NOR12018662`, Überschrift „Von der Verabredung eines künftigen Vertrages“), § 937 (`NOR12018663`, Überschrift „Von dem Verzicht auf Einwendungen“). Zum Vertragsschluss siehe `ABGB.Vertragsschluss`, zur Form `ABGB.Vertragsform`, zum Reugeld `ABGB.AngeldReugeld`.

Zitate:
* **§ 936 ABGB:** „Die Verabredung, künftig erst einen Vertrag schließen zu wollen, ist nur dann verbindlich, wenn sowohl die Zeit der Abschließung, als die wesentlichen Stücke des Vertrages bestimmt, und die Umstände inzwischen nicht dergestalt verändert worden sind, daß dadurch der ausdrücklich bestimmte, oder aus den Umständen hervorleuchtende Zweck vereitelt, oder das Zutrauen des einen oder andern Theiles verloren wird. Ueberhaupt muß auf die Vollziehung solcher Zusagen längstens in einem Jahre nach dem bedungenen Zeitpuncte gedrungen werden; widrigen Falls ist das Recht erloschen.“
* **§ 937 ABGB:** „Allgemeine, unbestimmte Verzichtleistungen auf Einwendungen gegen die Gültigkeit eines Vertrages sind ohne Wirkung.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §936"` (337 Treffer, die ersten zehn mit Text gelesen; sie betreffen fast alle die Umstandsklausel bei Unterhaltsvergleichen und sind nicht modelliert), dazu `ris.py judikatur "ABGB §936" --suchworte Vorvertrag` (55 Treffer, die ersten zwanzig mit Text gelesen), `"ABGB §937"` (6 Treffer, alle gelesen). Nicht abgefragt: die übrigen Treffer zu § 936, VwGH und VfGH.
* **§ 936, OGH RS0019160** (`ECLI:AT:OGH0002:1975:RS0019160`, 6 Entscheidungen, zuletzt 2016): »Vorvertrag ist die Verabredung, künftig einen Vertrag mit bestimmten Zeitpunkt schließen zu wollen.« **RS0018034** (`ECLI:AT:OGH0002:1957:RS0018034`, 7 Entscheidungen, zuletzt 2019): Ein Vorvertrag müsse so bestimmt sein, dass er jederzeit als Hauptvertrag verbindlich wäre; er müsse alle wesentlichen Vertragsbestimmungen des Hauptvertrages schon enthalten. **RS0019096** (`ECLI:AT:OGH0002:1976:RS0019096`, 2 Entscheidungen, zuletzt 2014): ebenso, der Vorvertrag müsse so bestimmt sein, dass er auch als Hauptvertrag verbindlich wäre. Das Modell führt die Bestimmtheit der Zeit und der wesentlichen Stücke als Wertungen (`zeitBestimmt`, `stueckeBestimmt`).
* **§ 936, OGH RS0018780** (`ECLI:AT:OGH0002:1957:RS0018780`, 9 Entscheidungen, zuletzt 2025): »Auf die Vollziehung eines Vorvertrages muß längstens in einem Jahr nach dem bedungenen Zeitpunkt gedrungen werden, widrigenfalls das Recht erloschen ist.« Das gibt den Wortlaut des Satzes 2 wieder.
* **§ 936, OGH 3 Ob 17/19z** (26. 4. 2019, `JJT_20190426_OGH0002_0030OB00017_19Z0000_000`, Abfrage 22. 12. 2026): Gedrungen werden müsse »durch eine – hier nicht behauptete – Klage auf Abschluss des Hauptvertrags (6 Ob 591/76 = SZ 49/160 = RS0018780 [T1]«, eine Aufforderung genügt also nicht. »Die Jahresfrist beginnt mit dem für den Abschluss des Hauptvertrags in Aussicht genommenen Zeitpunkt zu laufen (RS0018812)«. Der Wortlaut („gedrungen“) lässt das offen; das Modell nimmt den Tag der Klage (`gedrungenAm`). Nach **RS0018817** ist das Jahr eine Präklusivfrist.
* **§ 936, OGH RS0019079** (`ECLI:AT:OGH0002:1969:RS0019079`, 13 Entscheidungen, zuletzt 2019): Bei Vorliegen eines Vorvertrages könne nur der Abschluss des Hauptvertrages und nicht unmittelbar Erfüllung begehrt werden. **RS0017974** (`ECLI:AT:OGH0002:1994:RS0017974`, 10 Entscheidungen, zuletzt 2019) und **RS0031487** (`ECLI:AT:OGH0002:1990:RS0031487`, 10 Entscheidungen, zuletzt 2019): Liegt eine Einigung über Ware und Preis vor, sei bei Konsensualverträgen im Zweifel kein Vorvertrag anzunehmen. **RS0017217** (`ECLI:AT:OGH0002:1954:RS0017217`): mündliche Einigung über Kaufgegenstand und Preis begründe schon einen perfekten Kaufvertrag, nicht erst einen Vorvertrag. Die drei Sätze betreffen die Einordnung und die Rechtsfolge und sind nicht modelliert.
* **§ 936, OGH RS0019195** (`ECLI:AT:OGH0002:1949:RS0019195`, 16 Entscheidungen, zuletzt 2023): Für einen Optionsvertrag gelte ebenso wie für einen Vorvertrag die clausula rebus sic stantibus. **RS0016413** (`ECLI:AT:OGH0002:1991:RS0016413`, 5 Entscheidungen, zuletzt 2022): Die Bindung an die bloß faktische Vertrauenslage könne nicht stärker sein als die Bindung an einen Vorvertrag; der Vertragsabschluss könne daher auch bei Wegfall einer bloß bei einer Partei bestehenden Zweckvorstellung im Sinn des § 936 sanktionslos verweigert werden. Das entspricht dem Teil des Satzes 1 über die veränderten Umstände (`umstaende936`); die Reichweite im Einzelnen ist nicht modelliert.
* **§ 936, OGH RS0019140** (`ECLI:AT:OGH0002:1968:RS0019140`, 25 Entscheidungen, zuletzt 2024) und **RS0115633** (`ECLI:AT:OGH0002:2001:RS0115633`): Abgrenzung des Vorvertrags von der Option. **RS0017717** (`ECLI:AT:OGH0002:1968:RS0017717`, 3 Entscheidungen, zuletzt 2016): »Reugeld kann auch bei einem Vorvertrag bedungen werden.« Nicht modelliert.
* **§ 937, OGH RS0014945** (`ECLI:AT:OGH0002:1983:RS0014945`, 4 Entscheidungen, zuletzt 1999): Ein Verzicht auf die Anfechtung des Vertrages aus einem sonstigen Grunde sei als allgemeiner unbestimmter Einwendungsverzicht unverbindlich und vermöge auch die Vertragsanfechtung wegen Irrtums nicht auszuschließen. Das ist ein Fall des Wortlauts (Einwendungen gegen die Gültigkeit).
* **§ 937, OGH RS0018774** (`ECLI:AT:OGH0002:1980:RS0018774`, 2 Entscheidungen, zuletzt 1990): »Der unbestimmte Verzicht auf alle, dem Bürgen nach dem Gesetze zustehenden Einwendungen ist unwirksam.« **RS0018776** (`ECLI:AT:OGH0002:1985:RS0018776`, 1 Entscheidung, 1985): »§ 937 ABGB wird auch bei Verzicht auf ein Recht angewendet.« Siehe Spannungen.
* **§ 937, OGH RS0014027, RS0122227, RS0117756** (je gelesen): Schuldbekenntnis ohne Rechtsgrund, Gutbuchung auf dem Konto, AGB der Telefondienste. Nicht modelliert.

## Spannungen

### § 937: Reichweite des Verzichts
**Art:** Ergänzung

**Wortlaut:** § 937 „Allgemeine, unbestimmte Verzichtleistungen auf Einwendungen gegen die Gültigkeit eines Vertrages sind ohne Wirkung.“ (`NOR12018663`)

**Rechtsprechung:** OGH RS0018774: »Der unbestimmte Verzicht auf alle, dem Bürgen nach dem Gesetze zustehenden Einwendungen ist unwirksam.« OGH RS0018776: »§ 937 ABGB wird auch bei Verzicht auf ein Recht angewendet.«

**Modell:** Der Wortlaut nennt nur Einwendungen gegen die Gültigkeit eines Vertrages; die Rechtsprechung wendet § 937 auch auf den unbestimmten Verzicht auf die Einwendungen des Bürgen und auf den Verzicht auf ein Recht an. Beide Lesarten sind als `LesartVerzicht937` geführt; sie weichen nur bei diesen beiden Gegenständen ab (`lesarten_verzicht_weichen_nur_ab`, `verzicht_beispiele`). Ob die Rechtssätze über die beiden genannten Gegenstände hinaus reichen, sagen sie nicht.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 936 Satz 2 nennt die Frist „in einem Jahre nach dem bedungenen Zeitpuncte“. Das Modell lässt sie am gleichnamigen Tag des folgenden Jahres enden (`Datum.plusJahre`, Annahme 4) und rechnet das Dringen am letzten Tag noch als rechtzeitig.
* § 936 Satz 1 verlangt, dass „sowohl die Zeit der Abschließung, als die wesentlichen Stücke“ bestimmt sind. RS0018034 geht weiter (alle wesentlichen Bestimmungen des Hauptvertrags); das Modell hält beides als Bestimmtheit der wesentlichen Stücke.

## Befunde

* **§ 936 Satz 1: Die Verabredung eines künftigen Vertrages ist nur verbindlich, wenn Zeit der Abschließung und wesentliche Stücke bestimmt sind und die Umstände inzwischen nicht so verändert wurden, dass der Zweck vereitelt oder das Zutrauen verloren wird (`verbindlich_gdw`, `unbestimmt_nicht_verbindlich`, `umstaende_veraendert_nicht_verbindlich`, `verbindlich_beispiele`).**
* **§ 936 Satz 2: Auf die Vollziehung muss längstens in einem Jahr nach dem bedungenen Zeitpunkt gedrungen werden, sonst ist das Recht erloschen (`dringen_am_letzten_tag`, `dringen_zu_spaet`, `ohne_dringen_nach_frist`, `ohne_dringen_in_frist`, `frist_beispiele`, `frist_freie_tage`).**
* **§ 937: Allgemeine, unbestimmte Verzichtleistungen auf Einwendungen gegen die Gültigkeit eines Vertrages sind ohne Wirkung; ein bestimmter Verzicht nicht (`allgemeiner_verzicht_wirkungslos`, `bestimmter_verzicht_nicht_erfasst`, `lesarten_verzicht_weichen_nur_ab`, `verzicht_beispiele`).**

**Annahmen:** (1) Ob die Zeit der Abschließung und die wesentlichen Stücke bestimmt sind, ob der Zweck vereitelt oder das Zutrauen verloren wurde, ob der Verzicht allgemein und unbestimmt ist, sind Wertungen (`ja`, `nein`, `offen`). (2) Der bedungene Zeitpunkt, der Tag des Dringens und der Stichtag sind gültige Kalendertage und Eingaben. (3) Der Gegenstand des Verzichts (Einwendung gegen die Gültigkeit, Einwendung des Bürgen, Recht) ist eine Eingabe. (4) Die Jahresfrist endet am gleichnamigen Tag des Folgejahres (bei fehlendem Tag am Monatsletzten); fällt es auf einen Samstag, Sonntag oder Feiertag, genügt nach § 903 Satz 3 ABGB und Art 5 EuFrÜb der nächste Werktag, am Karfreitag ist das offen (`Grundlagen.MaterielleFrist`; eine Entscheidung gerade zu § 936 fand sich nicht, Suche 22. 12. 2026, Justiz, Volltext). Ob eine Hemmung oder Unterbrechung vorliegt, ist eine Behauptung der Eingabe; sie macht das Ergebnis nach der Frist `offen` (8 Ob 129/08s, siehe `Grundlagen.MaterielleFrist`). (5) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 936: Die Einordnung als Vorvertrag, Option oder Hauptvertrag (RS0019140, RS0115633, RS0017974, RS0031487, RS0017217, RS0019117), die Rechtsfolge (Abschluss des Hauptvertrags, RS0019079), Reugeld (RS0017717), Schriftform bei Vorverträgen zu Wohnungseigentum, die Umstandsklausel bei Unterhaltsvergleichen (alle zehn Treffer der ersten Abfrage), die Clausula rebus sic stantibus im Einzelnen (RS0019195, RS0016413). Ob eine rechtzeitige Klage auch gehörig fortgesetzt wurde (§ 1497 ABGB, bei Präklusivfristen analog); `gewahrt` setzt es voraus.
* § 937: Der Verzicht im Einzelfall, Schuldbekenntnisse (RS0014027), AGB-Kontrolle (RS0117756), Gutbuchungen (RS0122227).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 936, 937 ABGB, OGH RS0019160, RS0018780, RS0018776 | `verbindlich_gdw`, `dringen_am_letzten_tag`, `ohne_dringen_nach_frist`, `lesarten_verzicht_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Vorvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristMitHemmung bis_zum_ende_mit_hemmung ohne_hemmung)

/-! ## Verbindlichkeit (§ 936 Satz 1) -/

/-- § 936 Satz 1: Die Verabredung ist nur verbindlich, wenn die Zeit der Abschließung (`zeitBestimmt`) und die wesentlichen Stücke (`stueckeBestimmt`) bestimmt sind und die Umstände inzwischen nicht so verändert wurden, dass der Zweck vereitelt (`zweckVereitelt`) oder das Zutrauen verloren wird (`zutrauenVerloren`). -/
def verbindlich936 (zeitBestimmt stueckeBestimmt zweckVereitelt zutrauenVerloren : Wertung) : Wertung :=
  (zeitBestimmt.und stueckeBestimmt).und (umstaende936 zweckVereitelt zutrauenVerloren).nicht
where
  /-- Die Umstände haben sich so verändert, dass der Zweck vereitelt oder das Zutrauen verloren wird. -/
  umstaende936 (zweckVereitelt zutrauenVerloren : Wertung) : Wertung := zweckVereitelt.oder zutrauenVerloren

/-- **Befund (§ 936 Satz 1):** Die Verabredung ist genau dann (feststehend) verbindlich, wenn Zeit und Stücke bestimmt sind und weder Zweck vereitelt noch Zutrauen verloren ist. -/
theorem verbindlich_gdw (a b c d : Wertung) :
    verbindlich936 a b c d = .ja ↔ a = .ja ∧ b = .ja ∧ c = .nein ∧ d = .nein := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [verbindlich936, verbindlich936.umstaende936, Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Befund (§ 936 Satz 1):** Ist die Zeit der Abschließung oder sind die wesentlichen Stücke nicht bestimmt, ist die Verabredung nicht verbindlich. -/
theorem unbestimmt_nicht_verbindlich (c d : Wertung) :
    verbindlich936 .nein .ja c d = .nein ∧ verbindlich936 .ja .nein c d = .nein := by
  cases c <;> cases d <;> simp [verbindlich936, verbindlich936.umstaende936, Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Befund (§ 936 Satz 1):** Haben sich die Umstände so verändert, dass der Zweck vereitelt wird oder das Zutrauen verloren geht, ist die Verabredung nicht verbindlich, auch wenn Zeit und Stücke bestimmt sind. -/
theorem umstaende_veraendert_nicht_verbindlich :
    verbindlich936 .ja .ja .ja .nein = .nein ∧ verbindlich936 .ja .ja .nein .ja = .nein := by
  decide

/-- Beispiele (Grenzen): alles bestimmt und unverändert: verbindlich; Umstände offen: offen. -/
theorem verbindlich_beispiele :
    verbindlich936 .ja .ja .nein .nein = .ja ∧ verbindlich936 .ja .ja .offen .nein = .offen := by
  decide

/-! ## Jahresfrist (§ 936 Satz 2) -/

/-- Stand des Rechts auf Vollziehung. -/
inductive Recht where
  /-- Es wurde rechtzeitig gedrungen: Das Recht ist gewahrt. -/
  | gewahrt
  /-- Die Frist läuft noch. -/
  | frist
  /-- Ob die Frist gewahrt ist oder noch läuft, ist nicht geklärt (Ende am Karfreitag, behauptete Hemmung oder Unterbrechung). -/
  | offen
  /-- Das Recht ist erloschen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- § 936 Satz 2: Auf die Vollziehung muss längstens in einem Jahr nach dem bedungenen Zeitpunkt gedrungen werden; sonst ist das Recht erloschen. `gedrungenAm`: der Tag, an dem die Klage auf Abschluss des Hauptvertrags bei Gericht einlangte (3 Ob 17/19z), falls vorhanden; `stichtag`: der Tag der Betrachtung. Der Fristablauftag gehört noch zur Frist; ist er ein Samstag, Sonntag oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das `offen` (Annahme 4). `hemmungBehauptet`: Ist eine Hemmung oder Unterbrechung behauptet, ist nach der Frist `offen`, was sonst erloschen wäre. -/
def recht936 (k : Fristkalender) (bedungen stichtag : Datum) (gedrungenAm : Option Datum) (hemmungBehauptet : Bool) : Recht :=
  let ende := Datum.plusJahre bedungen 1
  match gedrungenAm with
  | some g =>
    match inFristMitHemmung k ende g hemmungBehauptet with
    | .ja => .gewahrt
    | .offen => .offen
    | .nein => .erloschen
  | none =>
    match inFristMitHemmung k ende stichtag hemmungBehauptet with
    | .ja => .frist
    | .offen => .offen
    | .nein => .erloschen

/-- **Befund (§ 936 Satz 2):** Wird am letzten Tag der Jahresfrist gedrungen, ist das Recht gewahrt. -/
theorem dringen_am_letzten_tag (k : Fristkalender) (b s : Datum) (h : Bool) :
    recht936 k b s (some (Datum.plusJahre b 1)) h = .gewahrt := by
  simp [recht936, bis_zum_ende_mit_hemmung k (Datum.plusJahre b 1) (Datum.plusJahre b 1) h (by simp [Datum.le])]

/-- **Befund (§ 936 Satz 2):** Wird erst nach der Frist gedrungen (auch nach dem nächsten Werktag, wenn das Ende auf einen freien Tag fiel), ist das Recht erloschen. -/
theorem dringen_zu_spaet (k : Fristkalender) (b s g : Datum) (h : inFrist k (Datum.plusJahre b 1) g = .nein) :
    recht936 k b s (some g) false = .erloschen := by
  simp [recht936, ohne_hemmung, h]

/-- **Befund (§ 936 Satz 2):** Ohne Dringen ist das Recht nach Ablauf der Jahresfrist erloschen. -/
theorem ohne_dringen_nach_frist (k : Fristkalender) (b s : Datum) (h : inFrist k (Datum.plusJahre b 1) s = .nein) :
    recht936 k b s none false = .erloschen := by
  simp [recht936, ohne_hemmung, h]

/-- **Befund (§ 936 Satz 2):** Ohne Dringen läuft die Frist bis zum letzten Tag noch. -/
theorem ohne_dringen_in_frist (k : Fristkalender) (b s : Datum) (m : Bool) (h : Datum.le s (Datum.plusJahre b 1) = true) :
    recht936 k b s none m = .frist := by
  simp [recht936, bis_zum_ende_mit_hemmung k _ _ m h]

/-- Beispiele (Grenzen): bedungener Zeitpunkt 15. 3. 2027, Ende am Mittwoch: Klage am 15. 3. 2028 gewahrt, am 16. 3. 2028 erloschen, mit behaupteter Hemmung offen; ohne Klage am 15. 3. 2028 noch Frist, am 16. 3. 2028 erloschen; bedungen 29. 2. 2028: Ende 28. 2. 2029 (Annahme 4). -/
theorem frist_beispiele :
    recht936 (argKalender .offen) ⟨2027, 3, 15⟩ ⟨2028, 1, 1⟩ (some ⟨2028, 3, 15⟩) false = .gewahrt ∧
    recht936 (argKalender .offen) ⟨2027, 3, 15⟩ ⟨2028, 1, 1⟩ (some ⟨2028, 3, 16⟩) false = .erloschen ∧
    recht936 (argKalender .offen) ⟨2027, 3, 15⟩ ⟨2028, 1, 1⟩ (some ⟨2028, 3, 16⟩) true = .offen ∧
    recht936 (argKalender .offen) ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ none false = .frist ∧
    recht936 (argKalender .offen) ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ none false = .erloschen ∧
    recht936 (argKalender .offen) ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ none false = .frist ∧
    recht936 (argKalender .offen) ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ none false = .erloschen := by
  decide +kernel

/-- Beispiele (freier Endtag): bedungen 18. 3. 2027, Ende am Samstag, 18. 3. 2028: Klage am Montag, 20. 3., gewahrt, am 21. erloschen; ohne Klage läuft die Frist am Montag noch. Bedungen 14. 4. 2027, Ende am Karfreitag, 14. 4. 2028: am Dienstag nach Ostern offen (mit und ohne Klage), am Mittwoch erloschen. -/
theorem frist_freie_tage :
    recht936 (argKalender .offen) ⟨2027, 3, 18⟩ ⟨2028, 6, 1⟩ (some ⟨2028, 3, 20⟩) false = .gewahrt ∧
    recht936 (argKalender .offen) ⟨2027, 3, 18⟩ ⟨2028, 6, 1⟩ (some ⟨2028, 3, 21⟩) false = .erloschen ∧
    recht936 (argKalender .offen) ⟨2027, 3, 18⟩ ⟨2028, 3, 20⟩ none false = .frist ∧
    recht936 (argKalender .offen) ⟨2027, 4, 14⟩ ⟨2028, 6, 1⟩ (some ⟨2028, 4, 18⟩) false = .offen ∧
    recht936 (argKalender .offen) ⟨2027, 4, 14⟩ ⟨2028, 4, 18⟩ none false = .offen ∧
    recht936 (argKalender .offen) ⟨2027, 4, 14⟩ ⟨2028, 4, 19⟩ none false = .erloschen := by
  decide +kernel

/-! ## Verzicht auf Einwendungen (§ 937) -/

/-- Gegenstand des Verzichts. -/
inductive Gegenstand where
  /-- Einwendungen gegen die Gültigkeit eines Vertrages. -/
  | gueltigkeit
  /-- Die dem Bürgen nach dem Gesetz zustehenden Einwendungen (RS0018774). -/
  | buergeneinwendungen
  /-- Ein Recht (RS0018776). -/
  | recht
  deriving DecidableEq, Repr

/-- Lesart zu § 937: Wortlaut oder mit RS0018774 und RS0018776. -/
inductive LesartVerzicht937 where
  | wortlaut
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 937: Ist der Verzicht allgemein (`allgemein`) und unbestimmt (`unbestimmt`) und betrifft er den Gegenstand, ist er ohne Wirkung. Ergebnis: Ist der Verzicht ohne Wirkung? -/
def ohneWirkung937 (l : LesartVerzicht937) (g : Gegenstand) (allgemein unbestimmt : Wertung) : Wertung :=
  let erfasst := match l, g with
    | .wortlaut, .gueltigkeit => true
    | .wortlaut, _ => false
    | .mitRechtsprechung, _ => true
  if erfasst then allgemein.und unbestimmt else .nein

/-- **Befund (§ 937):** Ein allgemeiner und unbestimmter Verzicht auf Einwendungen gegen die Gültigkeit eines Vertrages ist ohne Wirkung, in beiden Lesarten. -/
theorem allgemeiner_verzicht_wirkungslos (l : LesartVerzicht937) :
    ohneWirkung937 l .gueltigkeit .ja .ja = .ja := by
  cases l <;> decide

/-- **Befund (§ 937):** Ist der Verzicht bestimmt oder nicht allgemein, trifft § 937 keine Aussage (die Wirkung steht nicht fest, sie wird nicht verneint). -/
theorem bestimmter_verzicht_nicht_erfasst (l : LesartVerzicht937) (a : Wertung) :
    ohneWirkung937 l .gueltigkeit a .nein = .nein ∧ ohneWirkung937 l .gueltigkeit .nein a = .nein := by
  cases l <;> cases a <;> simp [ohneWirkung937, Wertung.und]

/-- **Befund (Lesarten zu § 937):** Die Lesarten weichen nur ab, wenn der Gegenstand nicht die Gültigkeit betrifft und der Verzicht nicht ausgeschlossen allgemein und unbestimmt ist. -/
theorem lesarten_verzicht_weichen_nur_ab (g : Gegenstand) (a u : Wertung)
    (h : ohneWirkung937 .wortlaut g a u ≠ ohneWirkung937 .mitRechtsprechung g a u) :
    g ≠ .gueltigkeit ∧ a ≠ .nein ∧ u ≠ .nein := by
  cases g <;> cases a <;> cases u <;> simp_all [ohneWirkung937, Wertung.und]

/-- Beispiele (Spannung zu RS0018774, RS0018776): Der unbestimmte allgemeine Verzicht auf die Einwendungen des Bürgen oder auf ein Recht: nach dem Wortlaut nicht erfasst, mit der Rechtsprechung ohne Wirkung. -/
theorem verzicht_beispiele :
    ohneWirkung937 .wortlaut .buergeneinwendungen .ja .ja = .nein ∧ ohneWirkung937 .mitRechtsprechung .buergeneinwendungen .ja .ja = .ja ∧
    ohneWirkung937 .wortlaut .recht .ja .ja = .nein ∧ ohneWirkung937 .mitRechtsprechung .recht .ja .ja = .ja := by
  decide

end AustrianLawLean.ABGB.Vorvertrag

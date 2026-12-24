import AustrianLawLean.Grundlagen.Wertung

/-!
# § 879 ABGB: Sittenwidrigkeit der Haftung naher Angehöriger (Issue #397)

Rechtsprechung des OGH zu Bürgschaft, Schuldbeitritt und Garantie volljähriger Familienangehöriger ohne zulängliches Einkommen und Vermögen.
Die Frage von Issue #397: Sind Geschäftsunerfahrenheit und fehlendes Eigeninteresse Umstände der Gesamtwürdigung oder Voraussetzung?

Fassung: RIS, abgefragt am 24. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 879
(`NOR12018602`). Entscheidungstexte: RIS Justiz, gelesen am 24. Dezember 2026.

## Rechtsgrundlage

§ 879 Abs 1 ABGB (NOR12018602): „Ein Vertrag, der gegen ein gesetzliches Verbot oder gegen die guten Sitten verstößt, ist nichtig.“ Die
Merkmale unten stehen nicht im Gesetz, sondern in der Rechtsprechung.

## Rechtsprechung

* OGH 1 Ob 544/95, 27. 3. 1995 (SZ 68/64, ECLI:AT:OGH0002:1995:0010OB00544.95.0327.000): Das grobe Missverhältnis könne »erst dann
  bedeutsam werden, wenn der Angehörige aus Geschäftsunerfahrenheit ohne wesentliches Eigeninteresse am Zustandekommen des Vertrags«
  gehandelt habe (ebenso RS0048300). Dieselbe Entscheidung führt »die geschäftliche Unerfahrenheit« unter den Umständen der Abwägung an
  (ebenso RS0048309) und berücksichtigt das Interesse des Haftenden als künftiger Nachfolger im Unternehmen »bei der Abwägung der für und
  wider eine Sittenwidrigkeit der Garantie sprechenden Umstände«; die Sittenwidrigkeit wurde verneint.
* Beisätze zu RS0048300: OGH 4 Ob 354/98g, 26. 1. 1999 (T6): »Nicht sämtliche von der Rechtsprechung bisher aufgezählten Faktoren müssen
  kumulativ vorliegen«. OGH 8 Ob 301/99v, 24. 2. 2000 (T12, »teilweise abweichend wie T6«): »Diese Voraussetzungen für ein
  Sittenwidrigkeitsurteil müssen kumulativ vorliegen.« (T5 nennt als die drei Voraussetzungen die Elemente, die das Modell führt). OGH 8 Ob 100/03v, 25. 11. 2003 (T31): »Hier: Ein
  wesentliches Eigeninteresse des Beklagten an der Kreditgewährung an jene Gesellschaft, an der sie zu 25 % beteiligt war, schließt die
  Annahme der Sittenwidrigkeit einer Haftungsübernahme aus.« Zu OGH 1 Ob 39/10g, 20. 4. 2010, wiederholt der Rechtssatz die Formel des
  Hauptsatzes (T36) und vermerkt ‚Beis ähnlich wie T31‘; der Entscheidungstext ist nicht gelesen.
* OGH 8 Ob 253/99k, 11. 5. 2000 (ECLI:AT:OGH0002:2000:0080OB00253.99K.0511.000): Die Gesichtspunkte bildeten »ein bewegliches
  Beurteilungssystem«; ein Urteil sei erlaubt, wenn Indikatoren »in allen drei Systemelementen verwirklicht waren« und in der Gesamtschau
  erhebliches Gewicht hätten. Die drei Elemente: inhaltliche Missbilligung des Vertrags, Missbilligung seines Zustandekommens wegen verdünnter
  Entscheidungsfreiheit, Kenntnis oder fahrlässige Unkenntnis des Kreditgebers. Das krasse Missverhältnis sei auslösendes Moment und nicht
  Teil des beweglichen Systems. Dass der Bürge gar nicht behauptet hatte, geschäftlich besonders unerfahren zu sein, trat so weit zurück,
  »dass sie das Sittenwidrigkeitsurteil nicht abzuwenden vermag«, und zwar neben der Verharmlosung des Risikos durch den Bankangestellten
  und den Umständen der Geschwisterbürgschaft (ein ungedeckter Scheck des Bruders); der OGH bejahte die verdünnte Willensfreiheit und hob
  wegen fehlender Feststellungen zur Leistungsfähigkeit auf.
* OGH 6 Ob 117/00z, 28. 6. 2000 (ECLI:AT:OGH0002:2000:0060OB00117.00Z.0628.000): Trotz krassen Missverhältnisses keine Sittenwidrigkeit,
  weil »das für die Annahme des Sittenwidrigkeitsurteiles unerlässliche Element einer der Klägerin anzulastenden verdünnten
  Entscheidungsfreiheit der Beklagten fehlt«; keine Anhaltspunkte für Unerfahrenheit, »ein wesentliches Eigeninteresse« bestand. Die
  Haftung wurde nach § 25d KSchG gemäßigt.
* OGH 8 Ob 61/05m, 21. 7. 2005 (ECLI:AT:OGH0002:2005:0080OB00061.05M.0721.000): Die Bürgin habe nicht bewiesen, »dass sie aus
  Geschäftsunerfahrenheit ohne wesentliches Eigeninteresse am Zustandekommen des Vertrages« gehandelt habe; die Sittenwidrigkeit war in
  der Revision nicht mehr strittig.

## Zeitlicher Bereich

Die Fallgruppe ist Rechtsprechung zu § 879 Abs 1 ABGB ohne eigenen Stichtag; der OGH hat sie auch auf ältere Verträge angewandt (1 Ob 544/95,
8 Ob 253/99k). Die Mäßigung nach § 25d KSchG ist dagegen auf vor dem 1. 1. 1997 geschlossene Verträge nicht anzuwenden (§ 41a Abs 4 KSchG,
so 8 Ob 253/99k).

## Was modelliert ist

* **`Umstaende`:** das krasse Missverhältnis, die drei Systemelemente und das Gewicht in der Gesamtschau als `Wertung`; dazu, ob der Haftende
  geschäftsunerfahren war und ob er ein wesentliches Eigeninteresse hatte.
* **`nachElementen`:** Lesart „Umstand“: `ja` nur, wenn Missverhältnis, alle drei Elemente und das Gewicht feststehen. Unerfahrenheit und
  Eigeninteresse gehen nur über die Wertungen ein, die das Gericht trifft.
* **`nachVoraussetzung`:** Lesart „Voraussetzung“ (Wortlaut von RS0048300): zusätzlich geschäftsunerfahren und ohne wesentliches Eigeninteresse.
* **`sittenwidrig`:** die Antwort des Modells: das gemeinsame Ergebnis beider Lesarten, sonst `offen`.

**Annahmen:** Dass alle Elemente mit erheblichem Gewicht für die Sittenwidrigkeit auch genügen, ist eine Lesart von »ein
Sittenwidrigkeitsurteil dann erlaubt, wenn« (8 Ob 253/99k). In 8 Ob 253/99k traten die fehlende Unerfahrenheit und eine zugesagte Belohnung
zurück, die kein wesentliches Motiv war; über ein wesentliches Eigeninteresse
entscheidet die Entscheidung nicht. Dass die Lesart
‚Umstand‘ auch trotz eines wesentlichen Eigeninteresses `ja` sagen kann, ist eine **Analogie**. T31 (8 Ob 100/03v, ähnlich 1 Ob 39/10g) spricht
dagegen; gelesen ist keine Entscheidung, die trotz wesentlichen Eigeninteresses Sittenwidrigkeit bejaht. Die Antwort des Modells ist dort
nie `ja`. Das Ergebnis `nein` heißt nur: nicht sittenwidrig nach dieser Fallgruppe.
Andere Gründe (Wucher, § 879 Abs 2 Z 4 ABGB), die Aufklärung nach § 25c KSchG und die Mäßigung nach § 25d KSchG bleiben unberührt.

## Befunde

* **Die Lesarten gehen auseinander** (`lesarten_verschieden`): Sind alle Elemente feststehend, der Haftende aber nicht geschäftsunerfahren,
  sagt die Lesart „Umstand“ `ja`, die Lesart „Voraussetzung“ `nein`, das Modell `offen`.
* **Genau wann sie übereinstimmen** (`lesarten_gleich_gdw`): wenn die Elemente schon `nein` ergeben, wenn Unerfahrenheit und fehlendes
  Eigeninteresse feststehen, oder wenn die Elemente offen sind und dieses Merkmal nicht verneint ist.
* **Ein fehlendes Element genügt** (`ohne_element_nein`): Fehlt das Missverhältnis, eines der drei Elemente oder das Gewicht, ist das
  Ergebnis in beiden Lesarten `nein`, gleich wie unerfahren der Haftende war.

## Spannungen

### Geschäftsunerfahrenheit: Voraussetzung oder ein Umstand unter mehreren

**Art:** Höchstgericht

**Wortlaut:** § 879 Abs 1 ABGB (NOR12018602) nennt nur die guten Sitten; keines der Merkmale.

**Rechtsprechung:** OGH 1 Ob 544/95, 27. 3. 1995, und RS0048300: das Missverhältnis könne »erst dann bedeutsam werden, wenn der Angehörige
aus Geschäftsunerfahrenheit ohne wesentliches Eigeninteresse am Zustandekommen des Vertrags« gehandelt habe; derselbe Maßstab steht
beiläufig in OGH 8 Ob 61/05m, 21. 7. 2005 (die Sittenwidrigkeit war dort nicht mehr strittig). Dagegen OGH 4 Ob 354/98g, 26. 1. 1999 (T6): die
Faktoren müssten nicht sämtlich vorliegen, und OGH 8 Ob 253/99k, 11. 5. 2000: die nicht einmal behauptete besondere Unerfahrenheit trete
neben der Verharmlosung durch die Bank so weit zurück, »dass sie das Sittenwidrigkeitsurteil nicht abzuwenden vermag« (die Sache wurde
zurückverwiesen). Die Formel von RS0048300 führt der Rechtssatz auch noch zu OGH 1 Ob 39/10g, 20. 4. 2010 (T36), an. Zum Eigeninteresse
spricht OGH 8 Ob 100/03v, 25. 11. 2003 (T31), in seinem Fall für `nein`; zu 1 Ob 39/10g ist Ähnliches vermerkt.

**Modell:** keine der beiden Lesarten; `sittenwidrig` ist `offen`, wo sie verschieden ausgehen (`lesarten_verschieden`).

## Nicht modelliert

* Die Elemente selbst: Wann ein Missverhältnis krass, die Entscheidungsfreiheit verdünnt oder die Unkenntnis fahrlässig ist, sind Eingaben.
* Teilnichtigkeit (RS0113490), Aufklärungspflicht nach § 25c KSchG, Mäßigung nach § 25d KSchG (siehe `KSchG.Interzession`), Behauptungs- und Beweislast (RS0048300).
* Die Gewichtung einzelner Umstände im beweglichen System (siehe `Grundlagen.Abwaegung`).

## Stand der Suche (Issue #397, 24. 12. 2026)

RIS Justiz: Rechtssätze RS0048300, RS0048309, RS0113490; Rechtssatzsuche Norm „ABGB §879“ mit ‚Eigeninteresse‘, ‚Geschäftsunerfahrenheit
Bürgschaft‘ und ‚Bürgschaft Angehörige‘ (nur RS0048300); Textsuche ‚Bürgschaft wesentliches Eigeninteresse sittenwidrig‘ (10 Treffer,
gelesen 1 Ob 544/95, 8 Ob 253/99k, 6 Ob 117/00z, 8 Ob 61/05m und OLG Wien 16 R 35/26y, das vor allem zu § 25d KSchG und zu Wucher ergangen
und hier nicht verwendet ist; fünf Entscheidungen von 1998 und 1999 nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 879 ABGB, Haftung naher Angehöriger, OGH 1 Ob 544/95, 8 Ob 253/99k, 6 Ob 117/00z | `lesarten_gleich_gdw`, `ohne_element_nein`

namespace AustrianLawLean.ABGB.Angehoerigenbuergschaft

open Grundlagen.Wertung

/-- Die Umstände einer Haftungserklärung eines volljährigen Angehörigen ohne zulängliches Einkommen und Vermögen, so wie das Gericht sie
    wertet (8 Ob 253/99k). -/
structure Umstaende where
  /-- Krasses Missverhältnis zwischen Haftung und Leistungsfähigkeit (auslösendes Moment). -/
  missverhaeltnis : Wertung := .offen
  /-- Erstes Element: inhaltliche Missbilligung des Vertrags. -/
  inhalt : Wertung := .offen
  /-- Zweites Element: verdünnte Entscheidungsfreiheit beim Zustandekommen. -/
  freiheit : Wertung := .offen
  /-- Drittes Element: Kenntnis oder fahrlässige Unkenntnis des Kreditgebers. -/
  kenntnis : Wertung := .offen
  /-- Die Indikatoren haben in der Gesamtschau erhebliches Gewicht. -/
  gewicht : Wertung := .offen
  /-- Der Haftende war geschäftsunerfahren. -/
  unerfahren : Wertung := .offen
  /-- Der Haftende hatte ein wesentliches Eigeninteresse am Zustandekommen des Vertrags. -/
  eigeninteresse : Wertung := .offen
  deriving DecidableEq, Repr

/-- Lesart „Umstand“ (8 Ob 253/99k): Missverhältnis, alle drei Elemente und erhebliches Gewicht. -/
def nachElementen (u : Umstaende) : Wertung :=
  Wertung.und u.missverhaeltnis (Wertung.und u.inhalt (Wertung.und u.freiheit (Wertung.und u.kenntnis u.gewicht)))

/-- ‚Aus Geschäftsunerfahrenheit ohne wesentliches Eigeninteresse‘ (RS0048300). -/
def unerfahrenOhneInteresse (u : Umstaende) : Wertung := Wertung.und u.unerfahren (Wertung.nicht u.eigeninteresse)

/-- Lesart „Voraussetzung“ (Wortlaut von RS0048300): zusätzlich unerfahren und ohne wesentliches Eigeninteresse. -/
def nachVoraussetzung (u : Umstaende) : Wertung := Wertung.und (unerfahrenOhneInteresse u) (nachElementen u)

/-- Die Antwort des Modells: was beide Lesarten sagen, sonst `offen`. -/
def sittenwidrig (u : Umstaende) : Wertung :=
  if nachElementen u = nachVoraussetzung u then nachElementen u else .offen

/-- **Satz (nur in eine Richtung strenger):** Was nach der Lesart „Voraussetzung“ sittenwidrig ist, ist es auch nach der Lesart „Umstand“. -/
theorem voraussetzung_strenger (u : Umstaende) (h : nachVoraussetzung u = .ja) : nachElementen u = .ja := by
  unfold nachVoraussetzung at h
  generalize unerfahrenOhneInteresse u = x at h
  generalize nachElementen u = s at h ⊢
  cases x <;> cases s <;> first | rfl | exact absurd h (by decide)

/-- **Satz (wann die Lesarten übereinstimmen):** genau dann, wenn die Elemente schon `nein` ergeben, wenn ‚unerfahren und ohne
    Eigeninteresse‘ feststeht, oder wenn die Elemente offen sind und dieses Merkmal nicht verneint ist. -/
theorem lesarten_gleich_gdw (u : Umstaende) :
    nachElementen u = nachVoraussetzung u ↔
      nachElementen u = .nein ∨ unerfahrenOhneInteresse u = .ja ∨
        (nachElementen u = .offen ∧ unerfahrenOhneInteresse u ≠ .nein) := by
  unfold nachVoraussetzung
  generalize unerfahrenOhneInteresse u = x
  generalize nachElementen u = s
  cases x <;> cases s <;> decide

/-- **Satz (ein fehlendes Element genügt):** Ist das Missverhältnis, eines der drei Elemente oder das Gewicht verneint, lautet die Antwort
    `nein`, gleich was über Unerfahrenheit und Eigeninteresse feststeht (6 Ob 117/00z zur Entscheidungsfreiheit). -/
theorem ohne_element_nein (u : Umstaende)
    (h : u.missverhaeltnis = .nein ∨ u.inhalt = .nein ∨ u.freiheit = .nein ∨ u.kenntnis = .nein ∨ u.gewicht = .nein) :
    sittenwidrig u = .nein := by
  have hs : nachElementen u = .nein := by
    unfold nachElementen
    revert h
    cases u.missverhaeltnis <;> cases u.inhalt <;> cases u.freiheit <;> cases u.kenntnis <;> cases u.gewicht <;> decide
  have hv : nachVoraussetzung u = .nein := by
    unfold nachVoraussetzung
    rw [hs]
    cases unerfahrenOhneInteresse u <;> rfl
  simp [sittenwidrig, hs, hv]

/-- **Satz (wann die Antwort `ja` ist):** genau dann, wenn die Elemente feststehen und der Haftende unerfahren und ohne wesentliches
    Eigeninteresse war. -/
theorem sittenwidrig_ja_iff (u : Umstaende) :
    sittenwidrig u = .ja ↔ nachElementen u = .ja ∧ u.unerfahren = .ja ∧ u.eigeninteresse = .nein := by
  unfold sittenwidrig nachVoraussetzung unerfahrenOhneInteresse
  generalize nachElementen u = s
  cases s <;> cases u.unerfahren <;> cases u.eigeninteresse <;> decide

/-- Beispiel: alle Elemente feststehend, unerfahren, ohne Eigeninteresse. -/
def musterAlles : Umstaende :=
  { missverhaeltnis := .ja, inhalt := .ja, freiheit := .ja, kenntnis := .ja, gewicht := .ja,
    unerfahren := .ja, eigeninteresse := .nein }

/-- Beispiel: alle Elemente feststehend, aber nicht geschäftsunerfahren (angelehnt an die Frage, die 8 Ob 253/99k behandelt). -/
def musterNichtUnerfahren : Umstaende := { musterAlles with unerfahren := .nein }

example : sittenwidrig musterAlles = .ja := by decide

example : nachElementen musterAlles = .ja :=
  voraussetzung_strenger musterAlles (by decide)

example : nachElementen musterAlles = nachVoraussetzung musterAlles :=
  (lesarten_gleich_gdw musterAlles).2 (Or.inr (Or.inl (by decide)))

/-- **Satz (Die Lesarten gehen auseinander):** Stehen alle Elemente fest, fehlt aber die Geschäftsunerfahrenheit, sagt die eine `ja`, die andere `nein`, das Modell `offen`. -/
theorem lesarten_verschieden :
    nachElementen musterNichtUnerfahren = .ja ∧ nachVoraussetzung musterNichtUnerfahren = .nein ∧
      sittenwidrig musterNichtUnerfahren = .offen := by decide

/-- **Rechtsprechungssatz (OGH 6 Ob 117/00z, ECLI:AT:OGH0002:2000:0060OB00117.00Z.0628.000):** Krasses Missverhältnis, aber keine verdünnte
    Entscheidungsfreiheit: nicht sittenwidrig. Die übrigen Merkmale bleiben offen. -/
theorem ogh_6ob117_00z : sittenwidrig { missverhaeltnis := .ja, freiheit := .nein } = .nein :=
  ohne_element_nein _ (Or.inr (Or.inr (Or.inl rfl)))

example : sittenwidrig {} = .offen := by decide

end AustrianLawLean.ABGB.Angehoerigenbuergschaft

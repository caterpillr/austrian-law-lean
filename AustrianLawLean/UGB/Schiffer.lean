import AustrianLawLean.Grundlagen.Wertung

/-!
# Seehandel: Sorgfalt und Haftung des Schiffers, Reisevorbereitung, Ladung, Antritt der Reise (§§ 511 bis 516 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 511 (`NOR12022042`), § 512 (`NOR12022043`), § 513 (`NOR12022044`), § 514 (`NOR12022045`), § 515 (`NOR12022046`), § 516 (`NOR12022047`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Schiffer‘. Der RIS-Text der §§ 511 bis 516 trägt keinen Aufhebungsvermerk (Inkrafttreten 1. 3. 1939). **Geltung (RIS, 17. 12. 2026):** Das Fünfte Buch steht im RIS in der geltenden Fassung des UGB ohne Außerkrafttretensdatum und wurde zuletzt 2005 vom Gesetzgeber geändert (HaRÄG, BGBl. I Nr. 120/2005: § 486a neu, §§ 489 bis 510 aufgehoben, § 906 Abs 14 und 19 UGB); davor 1990 (Inkrafttreten 1. 8. 1990 bei § 474, § 479 und § 483). Als aufgehoben vermerkt ist nur § 474 (‚Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940‘); bei § 521 und § 566 Abs 2 steht der Vermerk ‚derogiert, zur Gesetzgebung ist nur der Bundesgesetzgeber zuständig (Art. 10 Abs. 1 Z 6 und 9 B-VG)‘; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen. Das Buch ist damit formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w; die RIS-Konsolidierung ist nicht authentisch, und der Text von dRGBl. I S 1609/1940 und die Materialien zum HaRÄG sind nicht gelesen. Das Modell rechnet nach dem RIS-Text. Modelliert ist die Sorgfaltspflicht und Haftung des Schiffers (§ 511), gegenüber wem er haftet und was die Anweisung des Reeders ändert (§ 512), die Pflichten vor dem Antritt der Reise (§ 513), zu Laden, Löschen, Stauung und Ballast (§ 514), die Ersatzpflichten bei Auslandsvorschriften und Kriegskontrebande (§ 515) und der Antritt der Reise samt Vertretung bei Verhinderung (§ 516). Wo der Text schweigt, ist das Ergebnis `offen`, nie `nein`; „nein“ steht nur, wo der Text es ausdrücklich bestimmt (§ 512 Abs 2) oder eine notwendige Bedingung feststehend fehlt (§ 516 Abs 2 Satz 2).

Zitate:
* **§ 511 UGB:**
  * § 511 Satz 1: „Der Führer des Schiffes (Schiffskapitän, Schiffer) ist verpflichtet, bei allen Dienstverrichtungen, namentlich bei der Erfüllung der von ihm auszuführenden Verträge, die Sorgfalt eines ordentlichen Schiffers anzuwenden.“
  * § 511 Satz 2: „Er haftet für jeden durch sein Verschulden entstehenden Schaden, insbesondere für den Schaden, welcher aus der Verletzung der in diesem und den folgenden Abschnitten ihm auferlegten Pflichten entsteht.“
* **§ 512 UGB:**
  * § 512 Abs 1: „Diese Haftung des Schiffers besteht nicht nur gegenüber dem Reeder, sondern auch gegenüber dem Befrachter, Ablader und Ladungsempfänger, dem Reisenden, der Schiffsbesatzung und demjenigen Schiffsgläubiger, dessen Forderung aus einem Kreditgeschäfte (§ 528) entstanden ist, insbesondere dem Bodmereigläubiger.“
  * § 512 Abs 2: „Der Schiffer wird dadurch, daß er auf Anweisung des Reeders gehandelt hat, den übrigen vorgenannten Personen gegenüber von der Haftung nicht befreit.“
  * § 512 Abs 3: „Durch eine solche Anweisung wird auch der Reeder persönlich verpflichtet, wenn er bei der Erteilung der Anweisung von dem Sachverhältnis unterrichtet war.“
* **§ 513 UGB:**
  * § 513: „Der Schiffer hat vor dem Antritte der Reise dafür zu sorgen, daß das Schiff in seetüchtigem Stande, gehörig eingerichtet und ausgerüstet, gehörig bemannt und verproviantiert ist und daß die zum Ausweise für Schiff, Besatzung und Ladung erforderlichen Papiere an Bord sind.“
* **§ 514 UGB:**
  * § 514 Abs 1: „Der Schiffer hat zu sorgen für die Tüchtigkeit der Gerätschaften zum Laden und Löschen sowie für die gehörige Stauung nach Seemannsbrauch, auch wenn die Stauung durch besondere Stauer bewirkt wird.“
  * § 514 Abs 2: „Er hat dafür zu sorgen, daß das Schiff nicht überladen und daß es mit dem nötigen Ballast und der erforderlichen Garnierung versehen wird.“
* **§ 515 UGB:**
  * § 515 Abs 1: „Wenn der Schiffer im Auslande die dort geltenden Vorschriften, insbesondere die Polizei-, Steuer- und Zollgesetze, nicht beobachtet, so hat er den daraus entstehenden Schaden zu ersetzen.“
  * § 515 Abs 2: „Desgleichen hat er den Schaden zu ersetzen, welcher daraus entsteht, daß er Güter ladet, von denen er wußte oder wissen mußte, daß sie Kriegskontrebande seien.“
* **§ 516 UGB:**
  * § 516 Abs 1: „Sobald das Schiff zum Abgehen fertig ist, hat der Schiffer die Reise bei der ersten günstigen Gelegenheit anzutreten.“
  * § 516 Abs 2 Satz 1: „Auch wenn er durch Krankheit oder anderer Ursachen verhindert ist, das Schiff zu führen, darf er den Abgang des Schiffes oder die Weiterfahrt nicht ungebührlich aufhalten; er muß vielmehr, wenn Zeit und Umstände gestatten, die Anordnung des Reeders einzuholen, diesem ungesäumt die Verhinderung anzeigen und für die Zwischenzeit die geeigneten Vorkehrungen treffen, im entgegengesetzten Falle einen anderen Schiffer einsetzen.“
  * § 516 Abs 2 Satz 2: „Für diesen Stellvertreter ist er nur insofern verantwortlich, als ihm bei dessen Wahl ein Verschulden zur Last fällt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 511, § 512, § 513, § 514, § 515 und § 516 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §511“ usw. ist im RIS nichts verzeichnet).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 511 Satz 2 sagt „jeden durch sein Verschulden entstehenden Schaden“; ob eine Sorgfaltsverletzung nach Satz 1 schon Verschulden ist und wer das Verschulden beweisen muss, sagt der Text nicht: Verschulden und Schaden sind Wertungen als Eingabe.
* § 512 Abs 1 nennt Befrachter, Ablader, Ladungsempfänger, Reisenden, Schiffsbesatzung und den Schiffsgläubiger mit Forderung aus einem Kreditgeschäft (§ 528); ob die Haftung auch anderen Personen gegenüber besteht, sagt der Text nicht (`offen`). Das Verhältnis zu § 486 (der Reeder haftet für Ansprüche aus Rechtsgeschäften des Schiffers nur mit Schiff und Fracht) und zu § 512 Abs 3 (der Reeder wird durch die Anweisung „persönlich“ verpflichtet) sagt der Text nicht ausdrücklich; das Modell rechnet Abs 3 nur für sich, ohne die Beschränkung des § 486 zu entscheiden.
* § 513 und § 514 sagen „dafür zu sorgen“: ob es auf den Erfolg oder auf die Bemühung ankommt, sagt der Text nicht; das Modell rechnet die Pflicht als erfüllt, wenn alle genannten Zustände vorliegen. Was „seetüchtig“, „gehörig“ und „nach Seemannsbrauch“ bedeutet, ist offen (Wertungen als Eingabe).
* § 515 Abs 1 sagt „wenn der Schiffer im Auslande die dort geltenden Vorschriften … nicht beobachtet“; ob ein Verschulden des Schiffers verlangt ist, sagt der Text nicht (nicht verlangt); die Ersatzpflicht nach § 511 Satz 2 bleibt davon unberührt.
* § 516 Abs 2 Satz 1 sagt „wenn Zeit und Umstände gestatten“ und „im entgegengesetzten Falle“: Gestatten Zeit und Umstände das Einholen der Anordnung nicht, ist ein anderer Schiffer einzusetzen. Ob die Pflicht zur Einsetzung auch besteht, wenn kein anderer Schiffer zu finden ist, sagt der Text nicht. Der Wortlaut „durch Krankheit oder anderer Ursachen“ steht im RIS-Text so; das Modell rechnet jede Verhinderung gleich.
* § 516 Abs 2 Satz 2 sagt „nur insofern verantwortlich, als ihm bei dessen Wahl ein Verschulden zur Last fällt“; ob „insofern“ den Umfang begrenzt, sagt der Text nicht: Das Modell rechnet nur das Ob (Verschulden bei der Wahl ist notwendig, nicht hinreichend).

## Befunde

* **Haftung (`haftung_gdw`, `haftung_beispiele`):** Der Schiffer haftet für den Schaden, den er verschuldet; feststehend nur, wenn Verschulden und Schaden feststehen.
* **Gegenüber wem (`haftung_gegenueber_gdw`, `anweisung_befreit_nicht`, `reeder_persoenlich_gdw`, `gegenueber_beispiele`):** Die Haftung besteht gegenüber den aufgezählten Personen; auf Anweisung des Reeders zu handeln befreit den Schiffer gegenüber den übrigen nicht; der Reeder wird durch eine solche Anweisung persönlich verpflichtet, wenn er unterrichtet war.
* **Reisevorbereitung (`vorbereitung_gdw`, `vorbereitung_eines_fehlt`, `vorbereitung_beispiele`):** Die Pflicht nach § 513 ist erfüllt, wenn alle fünf Zustände vorliegen; fehlt einer feststehend, ist sie nicht erfüllt.
* **Laden, Löschen, Stauung, Ballast (`stauer_unerheblich`, `lade_pflicht_gdw`, `ballast_pflicht_gdw`, `lade_beispiele`):** Die Pflicht gilt auch, wenn besondere Stauer die Stauung bewirken; sie ist erfüllt, wenn Gerätschaften und Stauung tüchtig sind, das Schiff nicht überladen ist und Ballast und Garnierung vorhanden sind.
* **Ersatzpflichten (`ersatz_ausland_gdw`, `ersatz_kontrebande_gdw`, `ersatz_beispiele`):** Der Schiffer ersetzt den Schaden aus der Nichtbeachtung ausländischer Vorschriften und aus dem Laden von Gütern, die er als Kriegskontrebande kannte oder kennen musste.
* **Antritt der Reise (`antritt_gdw`, `aufhalten_beispiele`, `anordnung_oder_ersatz_schiffer`, `gebote_nie_beide`, `antritt_beispiele`):** Ist das Schiff segelfertig, hat der Schiffer die Reise bei der ersten günstigen Gelegenheit anzutreten. Ist er verhindert, darf er den Abgang oder die Weiterfahrt nicht ungebührlich aufhalten (`aufhalten_beispiele`); die Anordnung des Reeders ist einzuholen (samt ungesäumter Anzeige und Vorkehrungen, im Modell ein Gebot), wenn Zeit und Umstände es gestatten, sonst ein anderer Schiffer einzusetzen; beides zugleich ist nie geboten.
* **Stellvertreter (`stellvertreter_nur_bei_wahlverschulden`, `stellvertreter_beispiele`):** Für den Stellvertreter ist der Schiffer nur verantwortlich, wenn ihn bei der Wahl ein Verschulden trifft; fehlt es feststehend, ist er nicht verantwortlich, trifft es zu, ist die Verantwortung nicht festgestellt (notwendige, nicht hinreichende Bedingung).

**Annahmen:**
* Tatsachen (Verhinderung, Segelfertigkeit, Einsetzen eines anderen Schiffers) sind Eingaben; unbestimmte Rechtsbegriffe (Verschulden, Schaden, Seetüchtigkeit, Zeit und Umstände) sind Wertungen mit Voreinstellung `offen`.
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf (formell geltend, selten angewendet).

## Nicht modelliert

* Höhe und Berechnung des Schadens, Beweislast, die Anforderungen an die Sorgfalt eines ordentlichen Schiffers im Einzelnen, die Rechte des Reeders gegen den Schiffer und das Verhältnis der Haftungen untereinander, und welche der drei Pflichten des § 516 Abs 2 Satz 1 (Anordnung einholen, ungesäumt anzeigen, geeignete Vorkehrungen) im Einzelnen erfüllt ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 511 bis 516 UGB (Seehandel: Sorgfalt und Haftung des Schiffers, Haftung auch gegenüber Ladungsbeteiligten, Anweisung des Reeders, Reisevorbereitung, Stauung, Ersatzpflichten, Antritt der Reise und Stellvertreter) | `haftung_gdw`, `anweisung_befreit_nicht`, `reeder_persoenlich_gdw`, `vorbereitung_gdw`, `stauer_unerheblich`, `antritt_gdw`, `gebote_nie_beide`, `stellvertreter_nur_bei_wahlverschulden`

namespace AustrianLawLean.UGB.Schiffer

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- `ja` nur, wenn die Wertung `ja` ist, sonst `offen` (hinreichende Bedingung, kein Umkehrschluss). -/
def nurJa (w : Wertung) : Wertung := if w = .ja then .ja else .offen

/-! ## § 511: Sorgfalt und Haftung -/

/-- § 511 Satz 1: Der Führer des Schiffes ist verpflichtet, bei allen Dienstverrichtungen die Sorgfalt eines ordentlichen Schiffers anzuwenden: Ist jemand Führer des Schiffes, trifft ihn die Pflicht (`ja`); sonst sagt § 511 nichts (`offen`).
    @key p511/t1/satz1 -/
def sorgfaltspflicht (fuehrerDesSchiffes : Bool) : Wertung := if fuehrerDesSchiffes then .ja else .offen

/-- § 511 Satz 2: Er haftet für jeden durch sein Verschulden entstehenden Schaden (`ja` nur, wenn Verschulden und Schaden feststehen, sonst `offen`).
    @key p511/t1/satz2 -/
def haftetFuerSchaden (verschulden schaden : Wertung) : Wertung := nurJa (Wertung.und verschulden schaden)

/-- **Befund (§ 511 Satz 2):** Der Schiffer haftet feststehend genau dann, wenn Verschulden und Schaden feststehen; sonst sagt der Text nichts, nie `nein`. -/
theorem haftung_gdw (v s : Wertung) :
    (haftetFuerSchaden v s = .ja ↔ v = .ja ∧ s = .ja) ∧ haftetFuerSchaden v s ≠ .nein := by
  cases v <;> cases s <;> simp [haftetFuerSchaden, nurJa, Wertung.und]

theorem haftung_beispiele :
    sorgfaltspflicht true = .ja ∧ sorgfaltspflicht false = .offen ∧
    haftetFuerSchaden .ja .ja = .ja ∧ haftetFuerSchaden .nein .ja = .offen ∧ haftetFuerSchaden .ja .offen = .offen := by decide

/-! ## § 512: Gegenüber wem, Anweisung des Reeders -/

/-- Die Person, gegenüber der die Haftung des Schiffers geprüft wird. -/
inductive Berechtigter where
  | reeder
  | befrachter
  | ablader
  | ladungsempfaenger
  | reisender
  | schiffsbesatzung
  /-- Schiffsgläubiger, dessen Forderung aus einem Kreditgeschäft (§ 528) entstanden ist, insbesondere Bodmereigläubiger. -/
  | kreditSchiffsglaeubiger
  /-- Jede andere Person: § 512 sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 512 Abs 1: Die Haftung des Schiffers besteht nicht nur gegenüber dem Reeder, sondern auch gegenüber dem Befrachter, Ablader und Ladungsempfänger, dem Reisenden, der Schiffsbesatzung und dem Schiffsgläubiger mit Forderung aus einem Kreditgeschäft: Besteht die Haftung nach § 511 und gehört die Person zu den genannten, besteht sie auch ihr gegenüber (`ja`); sonst sagt § 512 nichts (`offen`).
    @key p512/abs1 -/
def haftungGegenueber (b : Berechtigter) (haftungNach511 : Wertung) : Wertung :=
  match b with
  | .andere => .offen
  | _ => nurJa haftungNach511

/-- **Befund (§ 512 Abs 1):** Die genannten Personen sind erfasst, andere nicht (dort bleibt es offen). -/
theorem haftung_gegenueber_gdw (b : Berechtigter) (w : Wertung) :
    (haftungGegenueber b w = .ja ↔ b ≠ .andere ∧ w = .ja) ∧ haftungGegenueber b w ≠ .nein := by
  cases b <;> cases w <;> simp [haftungGegenueber, nurJa]

/-- § 512 Abs 2: Der Schiffer wird dadurch, dass er auf Anweisung des Reeders gehandelt hat, den übrigen vorgenannten Personen gegenüber von der Haftung nicht befreit (`nein`: nicht befreit); gegenüber dem Reeder und anderen Personen sagt Abs 2 nichts (`offen`), ebenso wenn er nicht auf Anweisung gehandelt hat.
    @key p512/abs2 -/
def befreitDurchAnweisung (b : Berechtigter) (aufAnweisungDesReedersGehandelt : Bool) : Wertung :=
  if aufAnweisungDesReedersGehandelt then
    match b with
    | .reeder | .andere => .offen
    | _ => .nein
  else .offen

/-- **Befund (§ 512 Abs 2):** Gegenüber den übrigen genannten Personen befreit die Anweisung nie. -/
theorem anweisung_befreit_nicht (b : Berechtigter) (hb : b ≠ .reeder ∧ b ≠ .andere) :
    befreitDurchAnweisung b true = .nein := by
  cases b <;> simp_all [befreitDurchAnweisung]

/-- § 512 Abs 3: Durch eine solche Anweisung wird auch der Reeder persönlich verpflichtet, wenn er bei der Erteilung der Anweisung von dem Sachverhältnis unterrichtet war (`ja`); war er es nicht oder ist es offen, sagt Abs 3 nichts (`offen`).
    @key p512/abs3 -/
def reederPersoenlichVerpflichtet (anweisungErteilt : Bool) (vomSachverhaeltnisUnterrichtet : Wertung := .offen) : Wertung :=
  if anweisungErteilt then nurJa vomSachverhaeltnisUnterrichtet else .offen

/-- **Befund (§ 512 Abs 3):** Der Reeder ist feststehend verpflichtet genau dann, wenn eine Anweisung erteilt wurde und er unterrichtet war; sonst offen, nie `nein`. -/
theorem reeder_persoenlich_gdw (a : Bool) (u : Wertung) :
    (reederPersoenlichVerpflichtet a u = .ja ↔ a = true ∧ u = .ja) ∧ reederPersoenlichVerpflichtet a u ≠ .nein := by
  cases a <;> cases u <;> simp [reederPersoenlichVerpflichtet, nurJa]

theorem gegenueber_beispiele :
    haftungGegenueber .befrachter .ja = .ja ∧ haftungGegenueber .reeder .ja = .ja ∧
    haftungGegenueber .kreditSchiffsglaeubiger .ja = .ja ∧ haftungGegenueber .andere .ja = .offen ∧
    haftungGegenueber .ablader .offen = .offen ∧
    befreitDurchAnweisung .befrachter true = .nein ∧ befreitDurchAnweisung .reeder true = .offen ∧
    befreitDurchAnweisung .befrachter false = .offen ∧
    reederPersoenlichVerpflichtet true .ja = .ja ∧ reederPersoenlichVerpflichtet true .nein = .offen ∧
    reederPersoenlichVerpflichtet false .ja = .offen := by decide

/-! ## § 513: Vorbereitung der Reise -/

/-- Die fünf Zustände, für die der Schiffer vor dem Antritt der Reise zu sorgen hat. -/
structure Reisevorbereitung where
  seetuechtig : Wertung := .offen
  gehoerigEingerichtetUndAusgeruestet : Wertung := .offen
  gehoerigBemannt : Wertung := .offen
  verproviantiert : Wertung := .offen
  papierenFuerSchiffBesatzungLadungAnBord : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 513: Der Schiffer hat vor dem Antritte der Reise dafür zu sorgen, dass das Schiff in seetüchtigem Stande, gehörig eingerichtet und ausgerüstet, gehörig bemannt und verproviantiert ist und dass die erforderlichen Papiere an Bord sind: Die Pflicht ist erfüllt (`ja`), wenn alle fünf Zustände vorliegen, nicht erfüllt (`nein`), wenn einer feststehend fehlt, sonst `offen`.
    @key p513/t1 -/
def vorbereitungErfuellt (v : Reisevorbereitung) : Wertung :=
  Wertung.und (Wertung.und (Wertung.und (Wertung.und v.seetuechtig v.gehoerigEingerichtetUndAusgeruestet) v.gehoerigBemannt)
    v.verproviantiert) v.papierenFuerSchiffBesatzungLadungAnBord

/-- **Befund (§ 513):** Die Pflicht ist feststehend erfüllt genau dann, wenn alle fünf Zustände feststehen. -/
theorem vorbereitung_gdw (v : Reisevorbereitung) :
    vorbereitungErfuellt v = .ja ↔ v.seetuechtig = .ja ∧ v.gehoerigEingerichtetUndAusgeruestet = .ja ∧ v.gehoerigBemannt = .ja ∧
      v.verproviantiert = .ja ∧ v.papierenFuerSchiffBesatzungLadungAnBord = .ja := by
  obtain ⟨a, b, c, d, e⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [vorbereitungErfuellt, Wertung.und]

/-- **Befund (§ 513):** Fehlt auch nur ein Zustand feststehend (hier: die Seetüchtigkeit), ist die Pflicht nicht erfüllt, was immer die anderen sind. -/
theorem vorbereitung_eines_fehlt (v : Reisevorbereitung) (h : v.seetuechtig = .nein) : vorbereitungErfuellt v = .nein := by
  obtain ⟨a, b, c, d, e⟩ := v
  simp at h
  subst h
  cases b <;> cases c <;> cases d <;> cases e <;> simp [vorbereitungErfuellt, Wertung.und]

theorem vorbereitung_beispiele :
    vorbereitungErfuellt ⟨.ja, .ja, .ja, .ja, .ja⟩ = .ja ∧ vorbereitungErfuellt ⟨.ja, .ja, .nein, .ja, .ja⟩ = .nein ∧
    vorbereitungErfuellt ⟨.ja, .ja, .offen, .ja, .ja⟩ = .offen ∧ vorbereitungErfuellt {} = .offen := by decide

/-! ## § 514: Laden, Löschen, Stauung, Ballast -/

/-- § 514 Abs 1: Der Schiffer hat zu sorgen für die Tüchtigkeit der Gerätschaften zum Laden und Löschen sowie für die gehörige Stauung nach Seemannsbrauch, auch wenn die Stauung durch besondere Stauer bewirkt wird: Die Pflicht ist erfüllt (`ja`), wenn beides vorliegt, nicht erfüllt (`nein`), wenn eines feststehend fehlt; ob besondere Stauer die Stauung bewirken, ändert nichts.
    @key p514/abs1 -/
def ladePflichtErfuellt (geraetschaftenTuechtig stauungGehoerig : Wertung) (_durchBesondereStauer : Bool) : Wertung :=
  Wertung.und geraetschaftenTuechtig stauungGehoerig

/-- **Befund (§ 514 Abs 1):** Ob die Stauung durch besondere Stauer bewirkt wird, ist für die Pflicht unerheblich. -/
theorem stauer_unerheblich (g s : Wertung) : ladePflichtErfuellt g s true = ladePflichtErfuellt g s false := rfl

/-- **Befund (§ 514 Abs 1):** Die Pflicht ist feststehend erfüllt genau dann, wenn Gerätschaften und Stauung feststehend in Ordnung sind. -/
theorem lade_pflicht_gdw (g s : Wertung) (b : Bool) : ladePflichtErfuellt g s b = .ja ↔ g = .ja ∧ s = .ja := by
  cases g <;> cases s <;> simp [ladePflichtErfuellt, Wertung.und]

/-- § 514 Abs 2: Der Schiffer hat dafür zu sorgen, dass das Schiff nicht überladen und mit dem nötigen Ballast und der erforderlichen Garnierung versehen wird: Die Pflicht ist erfüllt (`ja`), wenn alle drei Zustände vorliegen, nicht erfüllt (`nein`), wenn einer feststehend fehlt.
    @key p514/abs2 -/
def ballastPflichtErfuellt (nichtUeberladen noetigerBallast erforderlicheGarnierung : Wertung) : Wertung :=
  Wertung.und (Wertung.und nichtUeberladen noetigerBallast) erforderlicheGarnierung

/-- **Befund (§ 514 Abs 2):** Die Pflicht ist feststehend erfüllt genau dann, wenn alle drei Zustände feststehen. -/
theorem ballast_pflicht_gdw (a b c : Wertung) : ballastPflichtErfuellt a b c = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja := by
  cases a <;> cases b <;> cases c <;> simp [ballastPflichtErfuellt, Wertung.und]

theorem lade_beispiele :
    ladePflichtErfuellt .ja .ja false = .ja ∧ ladePflichtErfuellt .ja .nein true = .nein ∧ ladePflichtErfuellt .ja .offen true = .offen ∧
    ballastPflichtErfuellt .ja .ja .ja = .ja ∧ ballastPflichtErfuellt .nein .ja .ja = .nein ∧ ballastPflichtErfuellt .ja .offen .ja = .offen := by decide

/-! ## § 515: Ersatzpflichten -/

/-- § 515 Abs 1: Wenn der Schiffer im Auslande die dort geltenden Vorschriften, insbesondere die Polizei-, Steuer- und Zollgesetze, nicht beobachtet, so hat er den daraus entstehenden Schaden zu ersetzen (`ja` nur, wenn beides feststeht, sonst `offen`).
    @key p515/abs1 -/
def ersatzpflichtAuslandsvorschriften (imAuslandVorschriftenNichtBeobachtet schadenDaraus : Wertung) : Wertung :=
  nurJa (Wertung.und imAuslandVorschriftenNichtBeobachtet schadenDaraus)

/-- § 515 Abs 2: Desgleichen hat er den Schaden zu ersetzen, welcher daraus entsteht, dass er Güter ladet, von denen er wusste oder wissen musste, dass sie Kriegskontrebande seien (`ja` nur, wenn Laden, Wissen oder Wissenmüssen und Schaden feststehen, sonst `offen`).
    @key p515/abs2 -/
def ersatzpflichtKriegskontrebande (gueterGeladen schifferWusste schifferHatteWissenMuessen schadenDaraus : Wertung) : Wertung :=
  nurJa (Wertung.und (Wertung.und gueterGeladen (Wertung.oder schifferWusste schifferHatteWissenMuessen)) schadenDaraus)

/-- **Befund (§ 515 Abs 1):** Die Ersatzpflicht besteht feststehend genau dann, wenn beide Voraussetzungen feststehen; sonst offen, nie `nein`. -/
theorem ersatz_ausland_gdw (a s : Wertung) :
    (ersatzpflichtAuslandsvorschriften a s = .ja ↔ a = .ja ∧ s = .ja) ∧ ersatzpflichtAuslandsvorschriften a s ≠ .nein := by
  cases a <;> cases s <;> simp [ersatzpflichtAuslandsvorschriften, nurJa, Wertung.und]

/-- **Befund (§ 515 Abs 2):** Wissen und Wissenmüssen genügen gleichermaßen: Die Ersatzpflicht besteht, wenn eines von beiden feststeht. -/
theorem ersatz_kontrebande_gdw (g w m s : Wertung) :
    ersatzpflichtKriegskontrebande g w m s = .ja ↔ g = .ja ∧ (w = .ja ∨ m = .ja) ∧ s = .ja := by
  cases g <;> cases w <;> cases m <;> cases s <;> simp [ersatzpflichtKriegskontrebande, nurJa, Wertung.und, Wertung.oder]

theorem ersatz_beispiele :
    ersatzpflichtAuslandsvorschriften .ja .ja = .ja ∧ ersatzpflichtAuslandsvorschriften .nein .ja = .offen ∧
    ersatzpflichtKriegskontrebande .ja .nein .ja .ja = .ja ∧ ersatzpflichtKriegskontrebande .ja .ja .nein .ja = .ja ∧
    ersatzpflichtKriegskontrebande .ja .nein .nein .ja = .offen ∧ ersatzpflichtKriegskontrebande .ja .ja .ja .offen = .offen := by decide

/-! ## § 516: Antritt der Reise, Verhinderung, Stellvertreter -/

/-- § 516 Abs 1: Sobald das Schiff zum Abgehen fertig ist, hat der Schiffer die Reise bei der ersten günstigen Gelegenheit anzutreten: Ist das Schiff segelfertig und die Gelegenheit die erste günstige (`ja`), ist der Antritt geboten (`ja`); sonst sagt Abs 1 nichts (`offen`).
    @key p516/abs1 -/
def antrittGeboten (segelfertig : Bool) (ersteGuenstigeGelegenheit : Wertung := .offen) : Wertung :=
  if segelfertig then nurJa ersteGuenstigeGelegenheit else .offen

/-- **Befund (§ 516 Abs 1):** Der Antritt ist feststehend geboten genau dann, wenn das Schiff segelfertig ist und die erste günstige Gelegenheit feststeht; sonst offen, nie `nein`. -/
theorem antritt_gdw (s : Bool) (g : Wertung) :
    (antrittGeboten s g = .ja ↔ s = true ∧ g = .ja) ∧ antrittGeboten s g ≠ .nein := by
  cases s <;> cases g <;> simp [antrittGeboten, nurJa]

/-- § 516 Abs 2 Satz 1, erster Teil: Auch wenn er verhindert ist, das Schiff zu führen, darf der Schiffer den Abgang des Schiffes oder die Weiterfahrt nicht ungebührlich aufhalten: Ist er verhindert, hält er den Abgang oder die Weiterfahrt auf und ist das Aufhalten ungebührlich (`ja`), ist es unzulässig (`ja`); sonst sagt der Text nichts (`offen`; ein Verbot erlaubt nicht schon das Gegenteil).
    @key p516/abs2/satz1 -/
def aufhaltenUnzulaessig (verhindert haeltAbgangOderWeiterfahrtAuf : Bool) (ungebuehrlich : Wertung := .offen) : Wertung :=
  if verhindert && haeltAbgangOderWeiterfahrtAuf then nurJa ungebuehrlich else .offen

/-- § 516 Abs 2 Satz 1, zweiter Teil: Ist der Schiffer verhindert, das Schiff zu führen, muss er, wenn Zeit und Umstände gestatten, die Anordnung des Reeders einholen, diesem ungesäumt die Verhinderung anzeigen und für die Zwischenzeit die geeigneten Vorkehrungen treffen (`ja`, wenn Zeit und Umstände es gestatten; sonst `offen`). Der Text nennt diese drei Pflichten in einem Satz unter derselben Bedingung; das Modell bündelt sie zu einem Gebot (welche der drei erfüllt ist, rechnet es nicht).
    @key p516/abs2/satz1 -/
def anordnungEinholenGeboten (verhindert : Bool) (zeitUndUmstaendeGestatten : Wertung) : Wertung :=
  if verhindert then nurJa zeitUndUmstaendeGestatten else .offen

/-- § 516 Abs 2 Satz 1, dritter Teil: Im entgegengesetzten Falle (Zeit und Umstände gestatten es nicht) hat er einen anderen Schiffer einzusetzen (`ja`, wenn Zeit und Umstände es feststehend nicht gestatten; sonst `offen`).
    @key p516/abs2/satz1 -/
def anderenSchifferEinsetzenGeboten (verhindert : Bool) (zeitUndUmstaendeGestatten : Wertung) : Wertung :=
  if verhindert then nurJa (Wertung.nicht zeitUndUmstaendeGestatten) else .offen

/-- **Befund (§ 516 Abs 2):** Ist der Schiffer verhindert und steht fest, ob Zeit und Umstände es gestatten, ist genau eines der beiden Gebote feststehend: Anordnung einholen, sonst anderen Schiffer einsetzen. -/
theorem anordnung_oder_ersatz_schiffer (z : Wertung) (hz : z ≠ .offen) :
    (anordnungEinholenGeboten true z = .ja ∨ anderenSchifferEinsetzenGeboten true z = .ja) := by
  cases z <;> simp_all [anordnungEinholenGeboten, anderenSchifferEinsetzenGeboten, nurJa, Wertung.nicht]

/-- **Befund (§ 516 Abs 2):** Beide Gebote sind nie zugleich feststehend. -/
theorem gebote_nie_beide (v : Bool) (z : Wertung) :
    ¬ (anordnungEinholenGeboten v z = .ja ∧ anderenSchifferEinsetzenGeboten v z = .ja) := by
  cases v <;> cases z <;> simp [anordnungEinholenGeboten, anderenSchifferEinsetzenGeboten, nurJa, Wertung.nicht]

/-- § 516 Abs 2 Satz 2: Für den Stellvertreter ist der Schiffer nur insofern verantwortlich, als ihm bei dessen Wahl ein Verschulden zur Last fällt: Wurde ein Stellvertreter eingesetzt und fehlt das Verschulden bei der Wahl feststehend, ist er nicht verantwortlich (`nein`); sonst ist es offen (das Verschulden ist notwendig, nicht hinreichend).
    @key p516/abs2/satz2 -/
def verantwortlichFuerStellvertreter (stellvertreterEingesetzt : Bool) (verschuldenBeiWahl : Wertung) : Wertung :=
  if stellvertreterEingesetzt then (match verschuldenBeiWahl with | .nein => .nein | _ => .offen) else .offen

/-- **Befund (§ 516 Abs 2 Satz 2):** Ohne Verschulden bei der Wahl ist der Schiffer für den Stellvertreter nicht verantwortlich; mit Verschulden ist die Verantwortung dadurch allein nicht festgestellt. -/
theorem stellvertreter_nur_bei_wahlverschulden (v : Wertung) :
    verantwortlichFuerStellvertreter true v ≠ .ja ∧ (verantwortlichFuerStellvertreter true v = .nein ↔ v = .nein) := by
  cases v <;> simp [verantwortlichFuerStellvertreter]

theorem aufhalten_beispiele :
    aufhaltenUnzulaessig true true .ja = .ja ∧ aufhaltenUnzulaessig true true .nein = .offen ∧ aufhaltenUnzulaessig true true .offen = .offen ∧
    aufhaltenUnzulaessig true false .ja = .offen ∧ aufhaltenUnzulaessig false true .ja = .offen ∧ aufhaltenUnzulaessig true true = .offen := by decide

theorem antritt_beispiele :
    antrittGeboten true .ja = .ja ∧ antrittGeboten true .nein = .offen ∧ antrittGeboten false .ja = .offen ∧
    anordnungEinholenGeboten true .ja = .ja ∧ anordnungEinholenGeboten true .nein = .offen ∧
    anderenSchifferEinsetzenGeboten true .nein = .ja ∧ anderenSchifferEinsetzenGeboten true .ja = .offen ∧
    anordnungEinholenGeboten true .offen = .offen ∧ anderenSchifferEinsetzenGeboten true .offen = .offen ∧
    anordnungEinholenGeboten false .ja = .offen := by decide

theorem stellvertreter_beispiele :
    verantwortlichFuerStellvertreter true .nein = .nein ∧ verantwortlichFuerStellvertreter true .ja = .offen ∧
    verantwortlichFuerStellvertreter true .offen = .offen ∧ verantwortlichFuerStellvertreter false .nein = .offen := by decide

/-- Voreinstellungen (offen) und die Fälle ohne Verhinderung als Gegenprobe zur Mutationsprüfung. -/
theorem voreinstellungen_offen :
    reederPersoenlichVerpflichtet true = .offen ∧ antrittGeboten true = .offen ∧
    anderenSchifferEinsetzenGeboten false .nein = .offen ∧ anordnungEinholenGeboten false .ja = .offen := by decide

end AustrianLawLean.UGB.Schiffer

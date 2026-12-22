import AustrianLawLean.TNG.Ruecktritt
import AustrianLawLean.KSchG.Ruecktritt
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Teilzeitnutzung bei einer Verkaufsveranstaltung: Abgrenzung des TNG 2011 zu FAGG und § 3 KSchG

Quelle: RIS, Fassung vom 13. Dezember 2026, CC BY 4.0.

Fassung: FAGG (Gesetzesnummer `20008847`): § 1 (`NOR40279239`), § 3 (`NOR40279250`), § 20 (`NOR40279262`).

Fassung: KSchG (Gesetzesnummer `10002462`): § 3 (`NOR40204682`).

Fassung: TNG 2011 (Gesetzesnummer `20007145`): § 1 (`NOR40126614`), § 4 (`NOR40126617`).

* **§ 1 Abs 2 Z 9 FAGG** (Fern- und Auswärtsgeschäfte-Gesetz, Gesetzesnummer `20008847`, Paragraph `NOR40279239`):
  „Dieses Bundesgesetz gilt – soweit in § 8 Abs. 4 nicht anderes bestimmt ist – nicht für Verträge, […] 9. die in den
  Geltungsbereich der Richtlinie 2008/122/EG über den Schutz der Verbraucher im Hinblick auf bestimmte Aspekte von
  Teilzeitnutzungsverträgen, Verträgen über langfristige Urlaubsprodukte sowie Wiederverkaufs- und Tauschverträgen, ABl. Nr.
  L 33 vom 3.2.2009 S. 10, fallen,“
* **§ 3 Abs 3 Z 4 KSchG** (Konsumentenschutzgesetz, Gesetzesnummer `10002462`, Paragraph `NOR40204682`): „Das Rücktrittsrecht
  steht dem Verbraucher nicht zu, […] 4. bei Verträgen, die dem Fern- und Auswärtsgeschäfte-Gesetz oder dem
  Versicherungsvertragsgesetz unterliegen,“. Das Teilzeitnutzungsgesetz steht dort **nicht**.
* **§ 3 Abs 1 Satz 1 und 4 KSchG:** „Hat der Verbraucher seine Vertragserklärung weder in den vom Unternehmer für seine
  geschäftlichen Zwecke dauernd benützten Räumen noch bei einem von diesem dafür auf einer Messe oder einem Markt benützten
  Stand abgegeben, so kann er von seinem Vertragsantrag oder vom Vertrag zurücktreten.“ „Ist die Ausfolgung einer solchen
  Urkunde unterblieben, so steht dem Verbraucher das Rücktrittsrecht für eine Frist von zwölf Monaten und 14 Tagen ab
  Vertragsabschluss beziehungsweise Warenlieferung zu;“
* **§ 1 TNG 2011** (Gesetzesnummer `20007145`, Paragraph `NOR40126614`): Abs 1: „Dieses Bundesgesetz regelt bestimmte Aspekte von
  Teilzeitnutzungs-, Nutzungsvergünstigungs-, Tauschsystem- und Vermittlungsverträgen, die zwischen einem Unternehmer und
  einem Verbraucher (§ 1 KSchG) angebahnt oder abgeschlossen werden.“ Abs 2: „Soweit Vereinbarungen zum Nachteil des
  Verbrauchers von den Bestimmungen dieses Bundesgesetzes abweichen, sind sie unwirksam.“
* **§ 4 TNG 2011** (`NOR40126617`): „Wenn ein in § 1 genannter Vertrag einem Verbraucher auf einer Werbe- oder
  Verkaufsveranstaltung persönlich angeboten werden soll, hat der Unternehmer in der Einladung den Geschäftszweck und die Art
  der Veranstaltung deutlich darzulegen.“
* **§ 8 Abs 1 TNG 2011** und **§ 9 Abs 1 TNG 2011**: Wortlaut im Kopf von `TNG/Ruecktritt.lean`.

## Die Frage (Issue #760)

Ein Verbraucher unterschreibt auf einer Verkaufsveranstaltung im Urlaub (Hotel, Ausflug, Straßenwerbung mit anschließendem
Verkauf) einen Timesharing-Vertrag. Welches Rücktrittsrecht gilt: das FAGG (Auswärtsgeschäft, § 3 Z 1 FAGG), § 3 KSchG
(Haustürgeschäft) oder das TNG?

**Was der Wortlaut ergibt (Anwendung des Wortlauts, keine Entscheidung dazu im RIS):**

1. Das **FAGG gilt nicht**: Ein Vertrag im Geltungsbereich der Richtlinie 2008/122/EG ist nach § 1 Abs 2 Z 9 FAGG
   ausgenommen. Als Vertrag im Geltungsbereich der Richtlinie nimmt das Modell einen Vertrag im Anwendungsbereich
   des TNG 2011 (`Begriffe.imAnwendungsbereich`), außer dem Nutzungsvergünstigungsvertrag: Art 2 Abs 1 lit b der Richtlinie
   verlangt, dass der Verbraucher ‚in erster Linie‘ das Recht auf Preisnachlässe in Bezug auf eine Unterkunft erwirbt, § 2 Abs 1
   Z 2 TNG verlangt das nicht (das TNG setzt die Richtlinie um, § 21 TNG, Wortlaut im Kopf von
   `TNG/Begriffe.lean`; *Anwendung*, der Wortlaut von Z 9 verweist auf die Richtlinie, nicht auf das TNG). Für den
   Nutzungsvergünstigungsvertrag und für Verträge außerhalb des TNG bleibt das die Wertung `rl` des Aufrufers (`faggAusgenommen`).
2. Das **TNG-Rücktrittsrecht (§ 8 Abs 1) besteht für den Vertrag in jedem Fall**, unabhängig vom Ort des Abschlusses.
3. **§ 3 KSchG wird durch Z 4 nicht ausgeschlossen.** Z 4 nennt das FAGG und das VersVG, nicht das TNG; das FAGG gilt für den Vertrag
   nach Z 9 gerade nicht. Die Aussage, Z 4 schließe § 3 KSchG aus, soweit der Vertrag dem TNG unterliege (so die Vorrecherche im
   Issue #760), steht im Wortlaut nicht. Hat der Verbraucher seine Erklärung nicht in den Geschäftsräumen abgegeben und trifft keine
   andere Ausnahme des Abs 3 zu, steht ihm also nach dem Wortlaut auch das Rücktrittsrecht nach § 3 KSchG zu
   (`kschg_und_tng_nebeneinander`). Zum Unionsrecht siehe `## Spannungen`.
4. Ob das TNG als das speziellere Gesetz § 3 KSchG **verdrängt**, sagt kein Wortlaut und keine im RIS gefundene Entscheidung.
   Das Modell trägt die Frage als `Wertung` (`kschgVerdraengt`, ohne Voreinstellung: der Aufrufer nennt `ja`, `nein` oder `offen` ausdrücklich). Praktisch zählt sie nur, wenn das Ende
   der KSchG-Frist später liegt als das des TNG (`gesamtende`).

## Wo die beiden Fristen auseinandergehen

Fehlen dem Verbraucher bei Fristbeginn die Informationen nach § 5 Abs 1 TNG, endet die Frist nach § 9 Abs 1 TNG spätestens nach
drei Monaten und 14 Tagen (Lesart `kumulativ`, siehe `TNG/Ruecktritt.lean`). Ist ihm keine Urkunde mit Belehrung nach § 3 Abs 1
KSchG ausgefolgt worden und treffen die übrigen Voraussetzungen des § 3 zu, steht ihm das Rücktrittsrecht nach KSchG zwölf
Monate und 14 Tage zu. Für jedes gültige Abschlussdatum ab 2000 endet die
KSchG-Frist dann mindestens 273 Tage nach dem Ende der TNG-Frist, wenn das Vertragsdokument spätestens am Abschlusstag übergeben wurde und die
Informationen nie nachgereicht werden (bei späterer Übergabe beginnt die TNG-Frist später; sie kann dann sogar nach der KSchG-Frist
enden, `beispiel_spaete_uebergabe`). Satz: `ohne_information_kschg_laenger`, im Tagesmodell und vor jeder Verschiebung über
freie Tage; 273 wird erreicht (`beispiel_abstand_273`). Die 273 Tage gelten nur unter der Lesart `kumulativ`: Fehlt auch das
Rücktrittsformular, kann die TNG-Frist nach der anderen Lesart (`getrennt`, ein Jahr und 14 Tage) so lang sein wie die KSchG-Frist oder länger
(`beispiel_ohne_formblatt_offen`); `gesamtende` rechnet deshalb beide TNG-Enden. Ob die Vertragsunterlagen eine Urkunde im Sinn des § 3 Abs 1 KSchG sind, ist eine Tatsache des Einzelfalls und geht als
Parameter ein.

## Rechnung (Lesarten)

* Das KSchG rechnet in `KSchG.Ruecktritt.fristendeAb` mit 365 Tagen für „zwölf Monate“, das TNG-Modell mit Kalendermonaten
  (`Datum.plusMonate`). Die Brücke `kschgEnde` legt beide auf dieselbe Tageszahl (`Datum.toTag`); der Vertragstag ist der Tag des
  Abschlusses. Liegt ein 29. Februar im Zeitraum, kann `kschgEnde` (je nach Lesart der Reihenfolge von Monaten und Tagen) einen Tag
  vor dem Ende im Kalender liegen; die Untergrenze in
  `ohne_information_kschg_laenger` bleibt dann richtig, `gesamtende` und `endeFuerVertrag` geben in diesem Fall als
  KSchG-Ende den Tag des 365-Tage-Modells aus.
* Das TNG kennt das Rücktrittsrecht aus § 8 nur für Verträge im Anwendungsbereich; für andere Verträge sagt das Modul nichts
  (`false` heißt „nicht dieses Gesetz“, nicht „kein Rücktritt“).

## Befunde

* Z 4 KSchG sperrt das Recht nach § 3 KSchG für einen TNG-Vertrag (außer dem Nutzungsvergünstigungsvertrag) nicht: Das FAGG gilt für ihn nach Z 9 nicht
  (`z9_schliesst_fagg_aus`, ausgewiesen), und Z 4 nennt nur FAGG und VersVG (`z4_trifft_tng_nicht`). *Annahmen:* kein Versicherungsvertrag, und der
  Vertrag ist im Anwendungsbereich des TNG. Das Recht besteht dann neben dem TNG-Recht, wenn auch die übrigen Voraussetzungen des § 3
  zutreffen (Verbrauchergeschäft, nicht in den Geschäftsräumen, keine Anbahnung durch den Verbraucher, Besprechungen, keine
  Bagatelle, keine Abwesenheit des Unternehmers: `kschg_und_tng_nebeneinander`). Ob das Unionsrecht dem entgegensteht, ist offen
  (`## Spannungen`).
* In den Geschäftsräumen des Unternehmers gilt das TNG-Recht, das KSchG-Recht ohne Verstoß nach § 3 Abs 5 nicht
  (`tng_recht_ohne_kschg_in_geschaeftsraeumen`).
* Die offene Frage der Verdrängung ändert das Ende nur, wenn das KSchG-Ende nach dem TNG-Ende liegt
  (`gesamtende_offen_gdw`, `feststehend_schlaegt_offen`; ausgewiesen: sie entfalten `gesamtende`).

## Spannungen

### Zwölf Monate und 14 Tage nach § 3 KSchG neben den harmonisierten Fristen der Richtlinie 2008/122/EG
**Art:** Unionsrecht

**Wortlaut:** § 3 Abs 1 Satz 4 KSchG (`NOR40204682`): „Ist die Ausfolgung einer solchen Urkunde unterblieben, so steht dem Verbraucher
das Rücktrittsrecht für eine Frist von zwölf Monaten und 14 Tagen ab Vertragsabschluss beziehungsweise Warenlieferung zu;“

**Formblatt:** Die Formblätter in den Anhängen der Richtlinie sagen: ‚Über das Widerrufsrecht hinaus können nationale vertragsrechtliche
Bestimmungen dem Verbraucher zusätzliche Rechte verleihen, z. B. das Recht, den Vertrag im Falle einer unterlassenen Information zu beenden.‘
Das spricht neben Art 1 Abs 2 dafür, dass ein solches Recht möglich ist; ob § 3 KSchG eines ist, sagt es nicht.

**Richtlinie:** 2008/122/EG (CELEX 32008L0122, `eu-text-v1` sha256:3cd898c14a5283171f791bd91a87e287e116a2b47d5607896d32c1e1cf6003ad,
abgerufen am 22. 12. 2026), Erwägungsgrund 3: bestimmte Aspekte sollen ‚in vollem Umfang harmonisiert werden. Die Mitgliedstaaten
sollten keine von dieser Richtlinie abweichenden nationalen Bestimmungen beibehalten oder erlassen dürfen‘; Art 6 Abs 3 lit b lässt die
Widerrufsfrist bei fehlenden Informationen nach ‚drei Monate und 14 Kalendertage‘ enden (Beginn und Verschiebung: Abs 2 und 4). Art 1
Abs 2 lässt ‚allgemeine vertragsrechtliche Rechtsbehelfe‘ unberührt. Ob § 3 KSchG darunter fällt, sagt keine im RIS gefundene
Entscheidung; die Rechtsprechung des EuGH wurde nicht durchsucht.

**Modell:** `kschg_und_tng_nebeneinander` gibt das Ergebnis des österreichischen Wortlauts; die Verdrängung ist in `gesamtende` eine
Wertung (Parameter ‚kschgVerdraengt‘, auch `.offen`). `beispiel_abstand_273` zeigt, wie weit die beiden Enden auseinanderliegen.

## Rechtsprechung

Stand der Suche (Issue #760, teilweise), RIS am 13. 12. 2026: `judikatur "FAGG § 1" --gericht Justiz` ergab drei Rechtssätze
(RS0133969, RS0131791 zu Z 7, RS0131942 zu Abs 1 und § 13), keinen zu Z 9; `judikatur "TNG § 8"`, `"TNG § 1"` und
`"TNG 2011"` (Justiz): keine Treffer; `judikatur "KSchG § 3" --text`: kein Treffer mit „Teilzeit“. Eine Entscheidung zum
Verhältnis des TNG 2011 zu § 3 KSchG fand sich nicht. Die Entscheidung zu einem Vertrag nach dem TNG 1997 (OGH 3 Ob 132/15f,
siehe `TNG/Begriffe.lean`) betrifft die Bindungsdauer, nicht das Rücktrittsrecht.

## Nicht modelliert

* Die Verschiebung eines Fristendes, das auf einen Samstag, Sonntag oder Feiertag fällt (§ 903 ABGB, Europäisches
  Fristenübereinkommen; welche Regel für welche der beiden Fristen gilt, ist nicht geprüft). Alle Enden und ihr Vergleich in
  `gesamtende` stehen vor jeder Verschiebung; liegen die beiden Enden nahe beieinander, kann sie das Ergebnis ändern.
* Ob die Richtlinie 2008/122/EG dem Rücktrittsrecht nach § 3 KSchG entgegensteht (siehe `## Spannungen`).
* Weitere Ausnahmen des § 1 Abs 2 FAGG (Z 1 bis 8, 10 bis 14) und das Fernabsatzgeschäft: `faggSonst` ist ein Parameter.
* Das Versicherungsvertragsgesetz: `versVG` ist ein Parameter.
* Der Zeitpunkt: Die Sätze geben die zitierten geltenden Fassungen wieder. § 1 FAGG ist in dieser Fassung auf Verträge
  anzuwenden, die nach dem 30. September 2026 geschlossen werden (§ 20 Abs 5 FAGG, BGBl. I Nr. 59/2026); das FAGG selbst gilt
  für Fern- und Auswärtsgeschäfte ab 13. Juni 2014 (§ 20 Abs 2). § 3 KSchG (`NOR40204682`) steht seit 1. Jänner 2019 in dieser
  Fassung, das TNG 2011 gilt für Verträge ab 23. Februar 2011 (§ 19 Abs 1 TNG). Für Verträge bis 30. September 2026 sind die
  früheren Fassungen (auch des § 3 Abs 1 und 3 KSchG und seine Übergangsregeln) nicht geprüft; dazu sagt das Modul nichts. Die
  Voraussetzung ‚Abschlussjahr ab 2000‘ in `ohne_information_kschg_laenger` ist nur eine Grenze der Datumsrechnung.
* Der Vorbehalt des § 8 Abs 4 FAGG im Einleitungssatz des § 1 Abs 2 FAGG: § 8 Abs 4 nennt nur Verträge nach § 1 Abs 2 Z 2, 3
  und 8, nicht nach Z 9; er ändert hier nichts.
* Ein Vermittlungsvertrag über Rechte aus einem Nutzungsvergünstigungsvertrag, der nicht unter die Richtlinie fällt: Das Modell
  behandelt jeden Vermittlungsvertrag als Richtlinienvertrag und hat keine Eingabe dafür, was vermittelt wird (Annahme).
* § 3 Abs 5 KSchG ist nicht eigens behandelt: `kschgRecht` übernimmt ihn aus `KSchG.Ruecktritt.hatRuecktrittsrecht` samt dessen
  Lesart, dass er auch bei Abgabe in den Geschäftsräumen greift.
* Rücktritt nach § 3a KSchG, Rechtsfolgen des Rücktritts (§ 11 TNG gegen § 4 KSchG).
* Die Rückabwicklung, wenn beide Rechte nebeneinander bestehen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 2 Z 9 FAGG, § 3 KSchG, §§ 1, 4, 8, 9 TNG 2011 (keine Entscheidung gefunden) | `z4_trifft_tng_nicht`, `kschg_und_tng_nebeneinander`, `ohne_information_kschg_laenger`

namespace AustrianLawLean.TNG.Abgrenzung

open AustrianLawLean.Grundlagen

/-! ## Welches Gesetz gilt? -/

/-- § 1 Abs 2 Z 9 FAGG: Fällt der Vertrag in den Geltungsbereich der Richtlinie 2008/122/EG (dann ist er vom FAGG
    ausgenommen)? *Anwendung:* Im sachlichen Anwendungsbereich des TNG 2011 (`Begriffe.imAnwendungsbereich`) steht `ja` fest,
    außer beim Nutzungsvergünstigungsvertrag (das TNG ist dort weiter als Art 2 Abs 1 lit b der Richtlinie, ‚in erster Linie‘).
    Sonst gilt die Wertung `rl` des Aufrufers (auch `.offen`), nie still `nein`. -/
def faggAusgenommen (v : Begriffe.Vertrag) (rl : Wertung.Wertung) : Wertung.Wertung :=
  if Begriffe.imAnwendungsbereich v && v.art != .nutzungsverguenstigung then .ja else rl

/-- Unterliegt der Vertrag dem FAGG? `faggSonst`: Er ist ein Fernabsatz- oder Auswärtsgeschäft (§ 1 Abs 1, § 3 Z 1 und 2 FAGG)
    und keine andere Ausnahme des § 1 Abs 2 FAGG (Z 1 bis 8, 10 bis 14) trifft zu; Z 9 prüft `faggAusgenommen`. -/
def unterFagg (v : Begriffe.Vertrag) (faggSonst : Bool) (rl : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und (Wertung.Wertung.ofBool faggSonst) (Wertung.Wertung.nicht (faggAusgenommen v rl))

/-- § 8 Abs 1 TNG 2011: Der Verbraucher kann binnen 14 Tagen zurücktreten, bei jedem Vertrag im Anwendungsbereich,
    unabhängig vom Ort des Abschlusses. -/
def tngRuecktrittsrecht (v : Begriffe.Vertrag) : Bool := Begriffe.imAnwendungsbereich v

/-- Besteht das Rücktrittsrecht nach § 3 KSchG? Die Ausnahme des § 3 Abs 3 Z 4 (FAGG oder VersVG) wird aus `unterFagg` und
    `versVG` berechnet; der Merker `unterFaggOderVersVG` in `g` wird überschrieben. Fehlt eine andere Voraussetzung, ist das
    Ergebnis `nein`, auch wenn die Z 9 offen ist (feststehend schlägt offen). -/
def kschgRecht (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (faggSonst versVG : Bool)
    (rl : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und
    (Wertung.Wertung.ofBool (KSchG.Ruecktritt.hatRuecktrittsrecht { g with unterFaggOderVersVG := false }))
    (Wertung.Wertung.nicht (Wertung.Wertung.oder (unterFagg v faggSonst rl) (Wertung.Wertung.ofBool versVG)))

/-- **Satz (§ 1 Abs 2 Z 9 FAGG, ausgewiesen: entfaltet `faggAusgenommen`):** Für jeden Vertrag im Anwendungsbereich des TNG, der kein
    Nutzungsvergünstigungsvertrag ist, gilt das FAGG nicht, auch wenn er ein
    Auswärtsgeschäft ist. -/
theorem z9_schliesst_fagg_aus (v : Begriffe.Vertrag) (h : Begriffe.imAnwendungsbereich v = true) (hr : v.art ≠ .nutzungsverguenstigung) (b : Bool)
    (rl : Wertung.Wertung) : unterFagg v b rl = .nein := by
  cases b <;> simp [unterFagg, faggAusgenommen, h, hr] <;> rfl

/-- **Satz (§ 3 Abs 3 Z 4 KSchG, Versicherungsverträge):** Unterliegt der Vertrag dem VersVG, besteht das Recht nach § 3 KSchG nicht. -/
theorem versvg_schliesst_kschg_aus (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (b : Bool) (rl : Wertung.Wertung) :
    kschgRecht v g b true rl = .nein := by
  have h : ∀ x y : Wertung.Wertung, Wertung.Wertung.und x (Wertung.Wertung.nicht (Wertung.Wertung.oder y (.ofBool true))) = .nein := by
    intro x y; cases x <;> cases y <;> rfl
  exact h _ _

/-- **Satz (§ 3 Abs 3 Z 4 KSchG):** Für einen TNG-Vertrag, der kein Versicherungsvertrag ist, ändert die Z 4 nichts: Das Recht
    nach § 3 KSchG besteht genau dann, wenn es ohne die Z 4 bestünde, wie auch immer `faggSonst` und `rl` stehen. Das TNG ist in
    Z 4 nicht genannt, und das FAGG gilt wegen Z 9 nicht. -/
theorem z4_trifft_tng_nicht (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (b : Bool) (rl : Wertung.Wertung)
    (h : Begriffe.imAnwendungsbereich v = true) (hr : v.art ≠ .nutzungsverguenstigung) :
    kschgRecht v g b false rl =
      Wertung.Wertung.ofBool (KSchG.Ruecktritt.hatRuecktrittsrecht { g with unterFaggOderVersVG := false }) := by
  unfold kschgRecht
  rw [z9_schliesst_fagg_aus v h hr]
  cases KSchG.Ruecktritt.hatRuecktrittsrecht { g with unterFaggOderVersVG := false } <;> rfl

/-- **Satz (Auswärtsgeschäft im Urlaub, Wortlaut):** Für jeden Vertrag im Anwendungsbereich des TNG, den ein Verbraucher
    außerhalb der Geschäftsräume des Unternehmers (oder nach einer Werbefahrt in sie, Abs 2) abgegeben hat, ohne dass eine andere
    Ausnahme des § 3 Abs 3 KSchG zutrifft (Anbahnung durch den Verbraucher, keine Besprechungen, Bagatelle, Abwesenheit des
    Unternehmers) und der kein Versicherungsvertrag ist, bestehen das TNG-Recht und das Recht nach § 3 KSchG nebeneinander,
    auch dann, wenn der Vertrag ohne Z 9 ein FAGG-Geschäft wäre (`b` beliebig). Das ist der österreichische Wortlaut ohne eine
    Verdrängung durch das TNG (*Anwendung*, siehe Kopf und `## Spannungen`). -/
theorem kschg_und_tng_nebeneinander (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (b : Bool)
    (rl : Wertung.Wertung)
    (h : Begriffe.imAnwendungsbereich v = true) (hr : v.art ≠ .nutzungsverguenstigung) (hv : g.verbrauchergeschaeft = true)
    (ho : g.ort ≠ .geschaeftsraeume) (h1 : g.verbraucherAnbahnung = false) (h2 : g.keineBesprechungen = false)
    (h3 : KSchG.Ruecktritt.bagatelle g = false) (h5 : KSchG.Ruecktritt.abwesenheitOhneDraengen g = false) :
    tngRuecktrittsrecht v = true ∧ kschgRecht v g b false rl = .ja := by
  refine ⟨h, ?_⟩
  rw [z4_trifft_tng_nicht v g b rl h hr]
  have h3' : KSchG.Ruecktritt.bagatelle { g with unterFaggOderVersVG := false } = false := h3
  have h5' : KSchG.Ruecktritt.abwesenheitOhneDraengen { g with unterFaggOderVersVG := false } = false := h5
  have : KSchG.Ruecktritt.hatRuecktrittsrecht { g with unterFaggOderVersVG := false } = true := by
    unfold KSchG.Ruecktritt.hatRuecktrittsrecht KSchG.Ruecktritt.ausnahmeAbs3
    rw [h3', h5']
    simp [hv, ho, h1, h2]
  rw [this]; rfl

/-- **Gegenstück (Vertrag außerhalb des TNG):** Fällt der Vertrag auch nicht unter die Richtlinie (`rl := .nein`) und ist er sonst
    ein FAGG-Geschäft, gibt § 3 KSchG kein Rücktrittsrecht (Z 4). Ist `rl` offen, bleibt auch das offen (siehe Beispiel unten). -/
theorem fagg_geschaeft_kein_kschg (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft)
    (hv : Begriffe.imAnwendungsbereich v = false) :
    kschgRecht v g true false .nein = .nein := by
  unfold kschgRecht unterFagg faggAusgenommen
  rw [hv]
  cases KSchG.Ruecktritt.hatRuecktrittsrecht { g with unterFaggOderVersVG := false } <;> rfl

/-- **Satz (in den Geschäftsräumen):** Bei einem Vertrag im Anwendungsbereich des TNG, den der Verbraucher in den dauernd
    benützten Geschäftsräumen des Unternehmers (oder an seinem Messestand) abgegeben hat, besteht das TNG-Rücktrittsrecht, das
    Rücktrittsrecht nach § 3 KSchG aber nicht (ohne Verstoß gegen die GewO nach Abs 5). Hier unterscheidet der Ort der
    Erklärung die beiden Rechte. -/
theorem tng_recht_ohne_kschg_in_geschaeftsraeumen (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft)
    (b : Bool) (rl : Wertung.Wertung) (h : Begriffe.imAnwendungsbereich v = true) (hr : v.art ≠ .nutzungsverguenstigung) (ho : g.ort = .geschaeftsraeume)
    (hg : g.gewOVerstoss = false) :
    tngRuecktrittsrecht v = true ∧ kschgRecht v g b false rl = .nein := by
  refine ⟨h, ?_⟩
  rw [z4_trifft_tng_nicht v g b rl h hr]
  have : KSchG.Ruecktritt.hatRuecktrittsrecht { g with unterFaggOderVersVG := false } = false := by
    simp [KSchG.Ruecktritt.hatRuecktrittsrecht, ho, hg]
  rw [this]; rfl

/-! ## Die Fristen im Vergleich -/

/-- Die KSchG-Lage zu einer TNG-Lage: Vertragstag ist der Tag des Abschlusses, es werden keine Waren geliefert, `urkunde` ist
    der Tag, an dem der Verbraucher eine Urkunde mit Belehrung nach § 3 Abs 1 Satz 3 KSchG erhält (`none`: nie). -/
def kschgLage (f : TNG.Ruecktritt.Fristlage) (urkunde : Option Datum) : KSchG.Ruecktritt.Fristlage :=
  { vertragstag := f.abschluss.toTag, urkundeTag := urkunde.map Datum.toTag }

/-- Letzter Tag, an dem der Rücktritt nach § 3 KSchG abgesendet werden kann (§ 3 Abs 1, Abs 4; Tagesmodell von
    `KSchG.Ruecktritt.fristende` mit 365 Tagen für zwölf Monate; liegt ein 29. Februar im Zeitraum, ist das Ende im Kalender ein
    Tag später. Vor jeder Verschiebung über freie Tage). -/
def kschgEnde (f : TNG.Ruecktritt.Fristlage) (urkunde : Option Datum) : Nat :=
  KSchG.Ruecktritt.fristende (kschgLage f urkunde)

/-- Ohne Urkunde endet die KSchG-Frist 379 Tage nach dem Abschluss (365 Tage und 14 Tage; § 3 Abs 1 Satz 4 KSchG). -/
theorem kschgEnde_ohne_urkunde (f : TNG.Ruecktritt.Fristlage) :
    kschgEnde f none = f.abschluss.toTag + 379 := by
  simp [kschgEnde, kschgLage, KSchG.Ruecktritt.fristende, KSchG.Ruecktritt.anker, KSchG.Ruecktritt.fristendeAb,
    KSchG.Ruecktritt.jahrTage]

/-- **Satz (wo die Fristen auseinandergehen):** Für jede Fristlage mit gültigem Abschlussdatum ab 2000, bei der das Dokument am
    Abschlusstag oder früher übergeben wurde und die Informationen nach § 5 Abs 1 TNG nie ankamen, endet die KSchG-Frist ohne
    Urkunde mindestens 273 Tage nach dem Ende der TNG-Frist (Lesart `kumulativ` des § 9 Abs 1 Satz 2 TNG: drei Monate und 14
    Tage). Die Zahl 273 ist scharf (`beispiel_abstand_273`). -/
theorem ohne_information_kschg_laenger (f : TNG.Ruecktritt.Fristlage) (hd : f.abschluss.gueltig = true)
    (h2000 : 2000 ≤ f.abschluss.jahr) (hdok : f.dokument.toTag ≤ f.abschluss.toTag)
    (hi : f.informationen = none) :
    TNG.Ruecktritt.endeKumulativ f.lage + 273 ≤ kschgEnde f none := by
  have hb : f.beginnDatum = f.abschluss := by
    unfold TNG.Ruecktritt.Fristlage.beginnDatum
    have : ¬ f.abschluss.toTag < f.dokument.toTag := by omega
    simp [this]
  have a := TNG.Ruecktritt.Fristlage.lage_abstaende f (hb ▸ hd) (hb ▸ h2000)
  have hbeg : f.lage.beginn = f.abschluss.toTag := by
    simp [TNG.Ruecktritt.Fristlage.lage, hb]
  have hm : TNG.Ruecktritt.infoMangel f.lage = true := by
    simp [TNG.Ruecktritt.infoMangel, TNG.Ruecktritt.Fristlage.lage, hi]
  have hk : TNG.Ruecktritt.endeKumulativ f.lage ≤ f.lage.grenzeInfo + 14 := by
    unfold TNG.Ruecktritt.endeKumulativ
    simp only [hm, ite_true]
    omega
  rw [kschgEnde_ohne_urkunde]
  omega

/-- Der Abstand 273 aus `ohne_information_kschg_laenger` wird erreicht: Abschluss, Vertragsdokument und Rücktrittsformular
    (§ 6 Abs 5 TNG) am 1. Juni 2028, die Informationen nach § 5 Abs 1 nie. Die drei Monate enden am 1. September 2028 (92 Tage), das
    Ende der TNG-Frist 14 Tage danach (106 Tage nach dem Abschluss, 15. September 2028), die KSchG-Frist 379 Tage nach dem Abschluss
    (15. Juni 2029; im Zeitraum liegt kein 29. Februar, das Tagesmodell trifft den Kalender). Beide Enden sind Freitage. -/
def ohneInformationen : TNG.Ruecktritt.Fristlage :=
  { abschluss := ⟨2028, 6, 1⟩, dokument := ⟨2028, 6, 1⟩, informationen := none,
    ruecktrittsformular := some ⟨2028, 6, 1⟩ }

theorem beispiel_abstand_273 :
    TNG.Ruecktritt.endeKumulativ ohneInformationen.lage = (⟨2028, 9, 15⟩ : Datum).toTag ∧
    kschgEnde ohneInformationen none = (⟨2029, 6, 15⟩ : Datum).toTag ∧
    TNG.Ruecktritt.endeKumulativ ohneInformationen.lage = ohneInformationen.abschluss.toTag + 106 ∧
    kschgEnde ohneInformationen none = ohneInformationen.abschluss.toTag + 379 ∧
    TNG.Ruecktritt.endeKumulativ ohneInformationen.lage + 273 = kschgEnde ohneInformationen none := by decide

/-- Wird das Vertragsdokument erst ein Jahr nach dem Abschluss übergeben (1. Juni 2029), endet die TNG-Frist nach der KSchG-Frist:
    Die Hypothese `hdok` in `ohne_information_kschg_laenger` ist nötig. -/
theorem beispiel_spaete_uebergabe :
    let f := { ohneInformationen with dokument := ⟨2029, 6, 1⟩, ruecktrittsformular := some ⟨2029, 6, 1⟩ }
    kschgEnde f none < TNG.Ruecktritt.endeKumulativ f.lage := by decide

/-! ## Das Ende, wenn beide Rechte bestehen -/

/-- Ausgang der Frage nach dem letzten Tag der Rücktrittserklärung: ein bestimmter Tag oder `offen`. -/
inductive Ausgang where
  /-- Letzter Tag, an dem die Erklärung abgesendet werden kann. -/
  | am (tag : Nat)
  /-- Das Ende hängt an der offenen Frage, ob das TNG § 3 KSchG verdrängt. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ausgang ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Ausgang.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ausgang :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ausgang.offen

/-- Letzter Tag der Rücktrittserklärung bei einem bestimmten TNG-Ende. `tngEnde`: Ende nach §§ 8, 9 TNG; `kschg`: Ende nach § 3 Abs 1 KSchG, wenn dieses Recht
    besteht (`none`: besteht nicht). `kschgVerdraengt`: Verdrängt das TNG als das speziellere Gesetz das Recht nach § 3 KSchG?
    (Wertung, kein Wortlaut und keine Entscheidung im RIS; `ja`: nur das TNG-Ende, `nein`: das spätere der beiden Enden.)
    Bei `offen` steht das Ende fest, wenn das KSchG-Ende nicht nach dem TNG-Ende liegt, sonst bleibt es offen. Verglichen werden die
    Enden vor jeder Verschiebung über freie Tage. Dass das Ende nie vor dem TNG-Ende liegt, folgt aus dem Fortbestand der Rechte
    nach §§ 8, 9 TNG neben § 3 KSchG, nicht aus § 1 Abs 2 TNG (der betrifft nachteilige Vereinbarungen). -/
def gesamtendeAm (kschgVerdraengt : Wertung.Wertung) (tngEnde : Nat) (kschg : Option Nat) : Ausgang :=
  match kschg with
  | none => .am tngEnde
  | some k =>
    match kschgVerdraengt with
    | .ja => .am tngEnde
    | .nein => .am (max tngEnde k)
    | .offen => if k ≤ tngEnde then .am tngEnde else .offen

/-- **Satz (feststehend schlägt offen, ausgewiesen: entfaltet `gesamtendeAm`):** Liegt das KSchG-Ende nicht nach dem TNG-Ende (oder besteht das Recht nicht), steht das
    Ende fest, wie auch die Wertung steht. -/
theorem feststehendAm_schlaegt_offen (w : Wertung.Wertung) (t : Nat) (kschg : Option Nat)
    (h : ∀ k, kschg = some k → k ≤ t) : gesamtendeAm w t kschg = .am t := by
  cases kschg with
  | none => rfl
  | some k =>
    have hk := h k rfl
    cases w <;> simp [gesamtendeAm, hk, Nat.max_eq_left]

/-- **Satz (wann offen, ausgewiesen: entfaltet `gesamtendeAm`):** Das Ende ist offen genau dann, wenn die Wertung offen ist, das KSchG-Recht besteht und sein Ende nach
    dem TNG-Ende liegt. -/
theorem gesamtendeAm_offen_gdw (w : Wertung.Wertung) (t : Nat) (kschg : Option Nat) :
    gesamtendeAm w t kschg = .offen ↔ w = .offen ∧ ∃ k, kschg = some k ∧ t < k := by
  cases kschg with
  | none => simp [gesamtendeAm]
  | some k => cases w <;> by_cases hk : k ≤ t <;> simp [gesamtendeAm, hk] <;> omega

/-- **Satz (nie vor dem TNG-Ende, ausgewiesen: entfaltet `gesamtendeAm`):** Welche Wertung auch gilt, das Ergebnis liegt nie vor
    `tngEnde`. -/
theorem gesamtendeAm_nie_vor_tng (w : Wertung.Wertung) (t : Nat) (kschg : Option Nat) (e : Nat)
    (h : gesamtendeAm w t kschg = .am e) : t ≤ e := by
  cases kschg with
  | none => simp [gesamtendeAm] at h; omega
  | some k => cases w <;> by_cases hk : k ≤ t <;> simp_all [gesamtendeAm] <;> omega

/-- **Satz (Monotonie):** Entscheidet man die offene Frage, verfeinert sich das Ergebnis. -/
theorem gesamtendeAm_monoton (t : Nat) (kschg : Option Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung.Wertung => gesamtendeAm w t kschg) := by
  intro a a' h
  show gesamtendeAm a t kschg = Ausgang.offen ∨ gesamtendeAm a t kschg = gesamtendeAm a' t kschg
  have h : a = Wertung.Wertung.offen ∨ a = a' := h
  rcases h with h | h
  · subst h
    cases kschg with
    | none => cases a' <;> simp [gesamtendeAm]
    | some k => cases a' <;> by_cases hk : k ≤ t <;> simp [gesamtendeAm, hk]
  · subst h; exact Or.inr rfl

/-- **Satz (Exaktheit):** Ist das Ende offen, gibt es zwei Entscheidungen der Wertung mit verschiedenen bestimmten Enden (`ja`:
    das TNG-Ende, `nein`: das spätere KSchG-Ende). Offen ist das Ende also nur, weil die Frage wirklich etwas ändert. -/
theorem gesamtendeAm_exakt (t : Nat) (kschg : Option Nat) :
    Grundlagen.WertungSchnittstelle.Exakt (fun w : Wertung.Wertung => gesamtendeAm w t kschg) := by
  intro a ha
  have ho : gesamtendeAm a t kschg = .offen := by
    exact Classical.byContradiction fun hne => ha hne
  obtain ⟨hw, k, hk, htk⟩ := (gesamtendeAm_offen_gdw a t kschg).1 ho
  subst hw
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
  · show gesamtendeAm .ja t kschg ≠ Ausgang.offen
    subst hk; simp [gesamtendeAm]
  · show gesamtendeAm .nein t kschg ≠ Ausgang.offen
    subst hk; simp [gesamtendeAm]
  · show ¬ (gesamtendeAm .ja t kschg = Ausgang.offen ∨ gesamtendeAm .ja t kschg = gesamtendeAm .nein t kschg)
    subst hk
    simp [gesamtendeAm]
    omega

/-- Letzter Tag der Rücktrittserklärung mit dem TNG-Ende aus `TNG.Ruecktritt.fristende`: Ist dieses offen (`kumulativ` gegen `getrennt`,
    wenn Informationen und Rücktrittsformular fehlen), werden beide Enden gerechnet; stimmen die Ergebnisse überein, steht das Ende fest,
    sonst ist es offen. -/
def gesamtende (kschgVerdraengt : Wertung.Wertung) (tng : TNG.Ruecktritt.Fristende) (kschg : Option Nat) : Ausgang :=
  match tng with
  | .am t => gesamtendeAm kschgVerdraengt t kschg
  | .offen k g =>
    if gesamtendeAm kschgVerdraengt k kschg = gesamtendeAm kschgVerdraengt g kschg then gesamtendeAm kschgVerdraengt k kschg
    else .offen

/-- **Satz (nie vor dem TNG-Ende):** Ein feststehendes Ergebnis liegt nie vor dem TNG-Ende; bei offenem TNG-Ende vor keinem der beiden Enden. -/
theorem gesamtende_nie_vor_tng (w : Wertung.Wertung) (tng : TNG.Ruecktritt.Fristende) (kschg : Option Nat) (e : Nat)
    (h : gesamtende w tng kschg = .am e) :
    match tng with
    | .am t => t ≤ e
    | .offen k g => k ≤ e ∧ g ≤ e := by
  cases tng with
  | am t => exact gesamtendeAm_nie_vor_tng w t kschg e h
  | offen k g =>
    simp only [gesamtende] at h
    by_cases hh : gesamtendeAm w k kschg = gesamtendeAm w g kschg
    · rw [ite_eq_left hh] at h
      exact ⟨gesamtendeAm_nie_vor_tng w k kschg e h, gesamtendeAm_nie_vor_tng w g kschg e (hh ▸ h)⟩
    · rw [ite_eq_right hh] at h
      exact absurd h (by simp)

/-- **Satz (Monotonie):** Entscheidet man die offene Frage nach der Verdrängung, verfeinert sich das Ergebnis. -/
theorem gesamtende_monoton (tng : TNG.Ruecktritt.Fristende) (kschg : Option Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung.Wertung => gesamtende w tng kschg) := by
  intro a a' h
  show gesamtende a tng kschg = Ausgang.offen ∨ gesamtende a tng kschg = gesamtende a' tng kschg
  cases tng with
  | am t => exact gesamtendeAm_monoton t kschg a a' h
  | offen k g =>
    simp only [gesamtende]
    by_cases hh : gesamtendeAm a k kschg = gesamtendeAm a g kschg
    · rw [ite_eq_left hh]
      have h1 : gesamtendeAm a k kschg = Ausgang.offen ∨ gesamtendeAm a k kschg = gesamtendeAm a' k kschg :=
        gesamtendeAm_monoton k kschg a a' h
      have h2 : gesamtendeAm a g kschg = Ausgang.offen ∨ gesamtendeAm a g kschg = gesamtendeAm a' g kschg :=
        gesamtendeAm_monoton g kschg a a' h
      rcases h1 with h1 | h1
      · exact Or.inl h1
      · rcases h2 with h2 | h2
        · exact Or.inl (hh.trans h2)
        · have : gesamtendeAm a' k kschg = gesamtendeAm a' g kschg := h1.symm.trans (hh.trans h2)
          rw [ite_eq_left this]
          exact Or.inr h1
    · rw [ite_eq_right hh]
      exact Or.inl rfl

/-! ## Beide Schritte zusammen -/

/-- Letzter Tag der Rücktrittserklärung für einen Vertrag im Anwendungsbereich des TNG: zuerst, ob das Recht nach § 3 KSchG
    besteht (`kschgRecht`), dann `gesamtende`. Das KSchG-Ende `k` zählt nur, wenn das Recht besteht und das TNG es nicht
    verdrängt; ‚zählt nicht‘ ist damit ‚Recht besteht nicht oder ist verdrängt‘. Außerhalb des TNG sagt die Funktion nichts
    (`none`: kein TNG-Ende, und das Ende allein nach dem KSchG ist nicht Gegenstand dieses Moduls). -/
def endeFuerVertrag (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (faggSonst versVG : Bool)
    (rl kschgVerdraengt : Wertung.Wertung) (tngEnde : TNG.Ruecktritt.Fristende) (k : Nat) : Option Ausgang :=
  if tngRuecktrittsrecht v then
    some (gesamtende (Wertung.Wertung.oder (Wertung.Wertung.nicht (kschgRecht v g faggSonst versVG rl)) kschgVerdraengt)
      tngEnde (some k))
  else none

/-! ## Beispiel: Verkaufsveranstaltung im Urlaub -/

/-- Ein Teilzeitnutzungsvertrag über zehn Jahre (Beginn 1. Jänner 2027, letzter Tag 31. Dezember 2036). -/
def zehnJahre : Begriffe.Vertrag := { Begriffe.jahresvertrag with letzterTag := ⟨2036, 12, 31⟩ }

/-- Abschluss bei einer Verkaufsveranstaltung im Hotel, also außerhalb der Geschäftsräume des Unternehmers, mit
    Besprechungen, vom Unternehmer eingeladen, ohne Bagatelle. -/
def hotelVerkauf : KSchG.Ruecktritt.Geschaeft :=
  { verbrauchergeschaeft := true, ort := .ausserhalb, entgeltCent := 1500000 }

example : Begriffe.imAnwendungsbereich zehnJahre = true := by decide

/-- Hotelverkauf: Das FAGG gilt nicht, das TNG-Recht besteht, und das Recht nach § 3 KSchG ist nach dem österreichischen
    Wortlaut nicht durch Z 4 gesperrt, auch wenn der Vertrag ohne Z 9 ein Auswärtsgeschäft nach dem FAGG wäre. -/
example :
    unterFagg zehnJahre true .offen = .nein ∧ tngRuecktrittsrecht zehnJahre = true ∧
    kschgRecht zehnJahre hotelVerkauf true false .offen = .ja := by decide

/-- Dasselbe Geschäft, aber ein Vertrag über nur ein Jahr (nicht im Anwendungsbereich des TNG). Fällt er auch nicht unter die
    Richtlinie, gilt das FAGG, und § 3 KSchG ist nach Z 4 ausgeschlossen; ist das offen, bleibt beides offen. -/
example :
    unterFagg Begriffe.jahresvertrag true .nein = .ja ∧
    kschgRecht Begriffe.jahresvertrag hotelVerkauf true false .nein = .nein ∧
    kschgRecht Begriffe.jahresvertrag hotelVerkauf true false .offen = .offen ∧
    faggAusgenommen Begriffe.jahresvertrag .ja = .ja := by decide

/-- Nutzungsvergünstigungsvertrag über mehr als ein Jahr: im Anwendungsbereich des TNG, für Z 9 FAGG aber nur mit der Wertung
    `rl`. -/
example :
    let v : Begriffe.Vertrag := { zehnJahre with art := .nutzungsverguenstigung }
    Begriffe.imAnwendungsbereich v = true ∧ faggAusgenommen v .offen = .offen ∧ unterFagg v true .nein = .ja ∧
    kschgRecht v hotelVerkauf true false .ja = .ja := by decide

/-- Fehlen am 1. März 2027 die Informationen **und** das Rücktrittsformular, sind die TNG-Enden 15. Juni 2027 (`kumulativ`) und 15. März 2028
    (`getrennt`). Das KSchG-Ende (Tagesmodell) ist der 14. März 2028. Auch wenn das TNG § 3 KSchG nicht verdrängt, bleibt das Ende daher offen. -/
def ohneFormblatt : TNG.Ruecktritt.Fristlage :=
  { abschluss := ⟨2027, 3, 1⟩, dokument := ⟨2027, 3, 1⟩, informationen := none, ruecktrittsformular := none }

theorem beispiel_ohne_formblatt_offen :
    TNG.Ruecktritt.fristende ohneFormblatt.lage
      = .offen (⟨2027, 6, 15⟩ : Datum).toTag (⟨2028, 3, 15⟩ : Datum).toTag ∧
    kschgEnde ohneFormblatt none = (⟨2028, 3, 14⟩ : Datum).toTag ∧
    gesamtende .nein (TNG.Ruecktritt.fristende ohneFormblatt.lage) (some (kschgEnde ohneFormblatt none)) = .offen ∧
    gesamtende .ja (TNG.Ruecktritt.fristende ohneFormblatt.lage) (some (kschgEnde ohneFormblatt none)) = .offen ∧
    gesamtende .nein (.am 1) (some 2) = .am 2 := by decide

/-- Ein Nutzungsvergünstigungsvertrag, den die Richtlinie sicher nicht erfasst: Ob das FAGG gilt und damit § 3 KSchG ausscheidet,
    hängt an seinen übrigen Voraussetzungen (`faggSonst`). Sind sie erfüllt, bleibt das TNG-Ende allein; sonst zählt das spätere
    KSchG-Ende, wenn es feststeht. -/
theorem endeFuerVertrag_haengt_am_fagg :
    let v : Begriffe.Vertrag := { zehnJahre with art := .nutzungsverguenstigung }
    endeFuerVertrag v hotelVerkauf true false .nein .nein (.am 1) 2 = some (.am 1) ∧
    endeFuerVertrag v hotelVerkauf false false .nein .nein (.am 1) 2 = some (.am 2) := by
  decide

/-- Hotelverkauf ohne Informationen: Verdrängt das TNG nicht, gilt das KSchG-Ende; in den Geschäftsräumen (kein Recht nach
    § 3 KSchG) steht das TNG-Ende auch bei offener Verdrängung fest. -/
example :
    let t := TNG.Ruecktritt.fristende ohneInformationen.lage
    let e := TNG.Ruecktritt.endeKumulativ ohneInformationen.lage
    let k := kschgEnde ohneInformationen none
    t = .am e ∧
    endeFuerVertrag zehnJahre hotelVerkauf true false .offen .nein t k = some (.am k) ∧
    endeFuerVertrag zehnJahre hotelVerkauf true false .offen .offen t k = some .offen ∧
    endeFuerVertrag zehnJahre { hotelVerkauf with ort := .geschaeftsraeume } true false .offen .offen t k = some (.am e) ∧
    endeFuerVertrag Begriffe.jahresvertrag hotelVerkauf true false .nein .nein t k = none := by decide

/-- Im Beispiel `ohneInformationen` (Informationen nie erhalten, keine Urkunde nach § 3 Abs 1 KSchG): Das Ende nach dem TNG ist
    der 106. Tag nach dem Abschluss, das nach dem KSchG der 379. Ist offen, ob das TNG das Recht nach § 3 KSchG verdrängt, ist
    das Ende offen; wird die Frage entschieden, steht es fest. Hat der Verbraucher eine Urkunde mit Belehrung am Abschlusstag
    erhalten, liegt das KSchG-Ende nicht nach dem TNG-Ende, und das Ende steht auch bei offener Frage fest. -/
example :
    let t := TNG.Ruecktritt.fristende ohneInformationen.lage
    let k := kschgEnde ohneInformationen none
    gesamtende .offen t (some k) = .offen ∧
    gesamtende .ja t (some k) = .am (ohneInformationen.abschluss.toTag + 106) ∧
    gesamtende .nein t (some k) = .am (ohneInformationen.abschluss.toTag + 379) ∧
    gesamtende .offen t (some (kschgEnde ohneInformationen (some ⟨2028, 6, 1⟩))) = .am (ohneInformationen.abschluss.toTag + 106) := by decide

end AustrianLawLean.TNG.Abgrenzung

import AustrianLawLean.TNG.Ruecktritt
import AustrianLawLean.KSchG.Ruecktritt
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Teilzeitnutzung bei einer Verkaufsveranstaltung: Abgrenzung des TNG 2011 zu FAGG und § 3 KSchG

Quelle: RIS, Fassung vom 13. Dezember 2026, CC BY 4.0.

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
   ausgenommen. Als Vertrag, der in den Geltungsbereich der Richtlinie fällt, nimmt das Modell einen Vertrag im Anwendungsbereich des
   TNG 2011 (`Begriffe.imAnwendungsbereich`; das TNG setzt die Richtlinie um, § 21 TNG, Wortlaut im Kopf von
   `TNG/Begriffe.lean`; *Anwendung*, der Wortlaut von Z 9 verweist auf die Richtlinie, nicht auf das TNG).
2. Das **TNG-Rücktrittsrecht (§ 8 Abs 1) besteht für den Vertrag in jedem Fall**, unabhängig vom Ort des Abschlusses.
3. **§ 3 KSchG wird durch Z 4 nicht ausgeschlossen.** Z 4 nennt das FAGG und das VersVG, nicht das TNG; das FAGG gilt für den Vertrag
   nach Z 9 gerade nicht. Die Aussage, Z 4 schließe § 3 KSchG aus, soweit der Vertrag dem TNG unterliege (so die Vorrecherche im
   Issue #760), steht im Wortlaut nicht. Hat der Verbraucher seine Erklärung nicht in den Geschäftsräumen abgegeben und trifft keine
   andere Ausnahme des Abs 3 zu, steht ihm also nach dem Wortlaut auch das Rücktrittsrecht nach § 3 KSchG zu
   (`kschg_neben_tng`).
4. Ob das TNG als das speziellere Gesetz § 3 KSchG **verdrängt**, sagt kein Wortlaut und keine im RIS gefundene Entscheidung.
   Das Modell trägt die Frage als `Wertung` (`kschgVerdraengt`, ohne Voreinstellung: der Aufrufer nennt `ja`, `nein` oder `offen` ausdrücklich). Praktisch zählt sie nur, wenn das Ende
   der KSchG-Frist später liegt als das des TNG (`gesamtende`).

## Wo die beiden Fristen auseinandergehen

Fehlen dem Verbraucher bei Fristbeginn die Informationen nach § 5 Abs 1 TNG, endet die Frist nach § 9 Abs 1 TNG spätestens nach
drei Monaten und 14 Tagen (Lesart `kumulativ`, siehe `TNG/Ruecktritt.lean`). Ist ihm keine Urkunde mit Belehrung nach § 3 Abs 1
KSchG ausgefolgt worden, steht ihm das Rücktrittsrecht nach KSchG zwölf Monate und 14 Tage zu. Für jedes gültige Abschlussdatum ab 2000 endet die
KSchG-Frist dann mindestens 273 Tage nach dem Ende der TNG-Frist, wenn das Vertragsdokument spätestens am Abschlusstag übergeben wurde und die
Informationen nie nachgereicht werden (bei späterer Übergabe beginnt die TNG-Frist später, der Abstand ist dann kleiner und kann
verschwinden) (`ohne_information_kschg_laenger`; 273 wird erreicht, Beispiel
`beispiel_abstand_273`). Ob die Vertragsunterlagen eine Urkunde im Sinn des § 3 Abs 1 KSchG sind, ist eine Tatsache des Einzelfalls und geht als
Parameter ein.

## Rechnung (Lesarten)

* Das KSchG rechnet in `KSchG.Ruecktritt.fristendeAb` mit 365 Tagen für „zwölf Monate“, das TNG-Modell mit Kalendermonaten
  (`Datum.plusMonate`). Die Brücke `kschgEnde` legt beide auf dieselbe Tageszahl (`Datum.toTag`); der Vertragstag ist der Tag des
  Abschlusses. Für die Sätze genügt das, sie vergleichen Abstände.
* Das TNG kennt das Rücktrittsrecht aus § 8 nur für Verträge im Anwendungsbereich; für andere Verträge sagt das Modul nichts
  (`false` heißt „nicht dieses Gesetz“, nicht „kein Rücktritt“).

## Befunde

* Z 9 FAGG und Z 4 KSchG ergeben zusammen **keine** Lücke und **keinen** Ausschluss: Für einen TNG-Vertrag fehlt das FAGG-Recht
  (`z9_schliesst_fagg_aus`), und das Recht nach § 3 KSchG ist nicht durch Z 4 gesperrt (`z4_trifft_tng_nicht`,
  `kschg_neben_tng`). *Annahme:* Der Vertrag ist kein Versicherungsvertrag, und die Wertung „Geltungsbereich der Richtlinie“ ist
  mit dem Anwendungsbereich des TNG gleichgesetzt.
* In den Geschäftsräumen des Unternehmers gilt das TNG-Recht, das KSchG-Recht nicht (`tng_recht_ohne_kschg_in_geschaeftsraeumen`).
* Das Ende der Frist hängt an einer offenen Frage nur, wenn das KSchG-Ende später liegt als das TNG-Ende; sonst steht es fest
  (`feststehend_schlaegt_offen`, `gesamtende_offen_gdw`). Das Ende liegt nie vor dem TNG-Ende (`gesamtende_nie_vor_tng`).

## Rechtsprechung

Stand der Suche (Issue #760, teilweise), RIS am 13. 12. 2026: `judikatur "FAGG § 1" --gericht Justiz` ergab drei Rechtssätze
(RS0133969, RS0131791 zu Z 7, RS0131942 zu Abs 1 und § 13), keinen zu Z 9; `judikatur "TNG § 8"`, `"TNG § 1"` und
`"TNG 2011"` (Justiz): keine Treffer; `judikatur "KSchG § 3" --text`: kein Treffer mit „Teilzeit“. Eine Entscheidung zum
Verhältnis des TNG 2011 zu § 3 KSchG fand sich nicht. Die Entscheidung zu einem Vertrag nach dem TNG 1997 (OGH 3 Ob 132/15f,
siehe `TNG/Begriffe.lean`) betrifft die Bindungsdauer, nicht das Rücktrittsrecht.

## Nicht modelliert

* Weitere Ausnahmen des § 1 Abs 2 FAGG (Z 1 bis 8, 10 bis 14) und das Fernabsatzgeschäft: `faggSonst` ist ein Parameter.
* Das Versicherungsvertragsgesetz: `versVG` ist ein Parameter.
* Der Zeitpunkt: Die Sätze gelten für das TNG 2011 (Verträge ab 23. Februar 2011, § 19 Abs 1 TNG); die frühere Fassung des
  § 3 Abs 3 Z 4 KSchG ist nicht berücksichtigt (Wortlaut der geltenden Fassung: `NOR40204682`).
* Rücktritt nach § 3 Abs 5 und § 3a KSchG, Rechtsfolgen des Rücktritts (§ 11 TNG gegen § 4 KSchG).
* Die Rückabwicklung, wenn beide Rechte nebeneinander bestehen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TNG.Abgrenzung

open AustrianLawLean.Grundlagen

/-! ## Welches Gesetz gilt? -/

/-- § 1 Abs 2 Z 9 FAGG: Der Vertrag fällt in den Geltungsbereich der Richtlinie 2008/122/EG und ist deshalb vom FAGG
    ausgenommen. *Anwendung:* Als Geltungsbereich der Richtlinie gilt der sachliche Anwendungsbereich des TNG 2011
    (`Begriffe.imAnwendungsbereich`); `false` heißt nur: vom Modell nicht als Z 9 erkannt, nicht: das FAGG gilt. -/
def faggAusgenommen (v : Begriffe.Vertrag) : Bool := Begriffe.imAnwendungsbereich v

/-- Unterliegt der Vertrag dem FAGG? `faggSonst`: Er ist ein Fernabsatz- oder Auswärtsgeschäft (§ 1 Abs 1, § 3 Z 1 und 2 FAGG)
    und keine andere Ausnahme des § 1 Abs 2 FAGG (Z 1 bis 8, 10 bis 14) trifft zu; Z 9 prüft das Modell selbst. -/
def unterFagg (v : Begriffe.Vertrag) (faggSonst : Bool) : Bool := faggSonst && !faggAusgenommen v

/-- § 8 Abs 1 TNG 2011: Der Verbraucher kann binnen 14 Tagen zurücktreten, bei jedem Vertrag im Anwendungsbereich,
    unabhängig vom Ort des Abschlusses. -/
def tngRuecktrittsrecht (v : Begriffe.Vertrag) : Bool := Begriffe.imAnwendungsbereich v

/-- Der Sachverhalt für § 3 KSchG, wenn ein Vertrag nach dem TNG im Spiel sein kann: Der Merker `unterFaggOderVersVG`
    (§ 3 Abs 3 Z 4) wird aus `unterFagg` und dem Versicherungsvertragsgesetz berechnet, nicht von Hand gesetzt. Der Merker in
    `g` selbst wird überschrieben. -/
def kschgGeschaeft (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (faggSonst versVG : Bool) :
    KSchG.Ruecktritt.Geschaeft :=
  { g with unterFaggOderVersVG := unterFagg v faggSonst || versVG }

/-- **Satz (§ 1 Abs 2 Z 9 FAGG):** Für jeden Vertrag im Anwendungsbereich des TNG gilt das FAGG nicht, auch wenn er ein
    Auswärtsgeschäft ist. -/
theorem z9_schliesst_fagg_aus (v : Begriffe.Vertrag) (h : Begriffe.imAnwendungsbereich v = true) (b : Bool) :
    unterFagg v b = false := by
  simp [unterFagg, faggAusgenommen, h]

/-- **Satz (§ 3 Abs 3 Z 4 KSchG):** Für einen TNG-Vertrag, der kein Versicherungsvertrag ist, trifft die Ausnahme der Z 4 nicht
    zu, wie auch immer `faggSonst` steht. Das TNG ist in Z 4 nicht genannt, und das FAGG gilt wegen Z 9 nicht. -/
theorem z4_trifft_tng_nicht (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (b : Bool)
    (h : Begriffe.imAnwendungsbereich v = true) :
    (kschgGeschaeft v g b false).unterFaggOderVersVG = false := by
  simp [kschgGeschaeft, z9_schliesst_fagg_aus v h]

/-- **Satz (Auswärtsgeschäft im Urlaub, Wortlaut):** Für jeden Vertrag im Anwendungsbereich des TNG, den ein Verbraucher
    außerhalb der Geschäftsräume des Unternehmers (oder nach einer Werbefahrt in sie, Abs 2) abgegeben hat, ohne dass eine andere
    Ausnahme des § 3 Abs 3 KSchG zutrifft (Anbahnung durch den Verbraucher, keine Besprechungen, Bagatelle, Abwesenheit des
    Unternehmers) und der Vertrag kein Versicherungsvertrag ist (`versVG := false`), besteht das Rücktrittsrecht nach § 3 KSchG, und zwar auch dann, wenn der Vertrag ohne Z 9 ein
    FAGG-Geschäft wäre (`b` beliebig). Das ist der Wortlaut ohne eine Verdrängung durch das TNG (*Anwendung*, siehe Kopf). -/
theorem kschg_neben_tng (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft) (b : Bool)
    (h : Begriffe.imAnwendungsbereich v = true) (hv : g.verbrauchergeschaeft = true)
    (ho : g.ort ≠ .geschaeftsraeume) (h1 : g.verbraucherAnbahnung = false) (h2 : g.keineBesprechungen = false)
    (h3 : KSchG.Ruecktritt.bagatelle g = false) (h5 : KSchG.Ruecktritt.abwesenheitOhneDraengen g = false) :
    KSchG.Ruecktritt.hatRuecktrittsrecht (kschgGeschaeft v g b false) = true := by
  have h4 := z4_trifft_tng_nicht v g b h
  have h3' : KSchG.Ruecktritt.bagatelle (kschgGeschaeft v g b false) = false := h3
  have h5' : KSchG.Ruecktritt.abwesenheitOhneDraengen (kschgGeschaeft v g b false) = false := h5
  have hv' : (kschgGeschaeft v g b false).verbrauchergeschaeft = true := hv
  have ho' : (kschgGeschaeft v g b false).ort ≠ .geschaeftsraeume := ho
  have h1' : (kschgGeschaeft v g b false).verbraucherAnbahnung = false := h1
  have h2' : (kschgGeschaeft v g b false).keineBesprechungen = false := h2
  unfold KSchG.Ruecktritt.hatRuecktrittsrecht KSchG.Ruecktritt.ausnahmeAbs3
  simp [hv', ho', h1', h2', h3', h4, h5']

/-- **Gegenstück (Vertrag außerhalb des TNG):** Unterliegt der Vertrag nicht dem TNG, ist er aber ein FAGG-Geschäft, gibt § 3
    KSchG kein Rücktrittsrecht (Z 4; aus `KSchG.Ruecktritt.fagg_vertraege_nie_nach_kschg`). Der Vergleich mit
    `kschg_neben_tng` zeigt, wo Z 9 FAGG die Lage ändert. -/
theorem fagg_geschaeft_kein_kschg (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft)
    (hv : Begriffe.imAnwendungsbereich v = false) :
    KSchG.Ruecktritt.hatRuecktrittsrecht (kschgGeschaeft v g true false) = false := by
  apply KSchG.Ruecktritt.fagg_vertraege_nie_nach_kschg
  simp [kschgGeschaeft, unterFagg, faggAusgenommen, hv]

/-- **Satz (in den Geschäftsräumen):** Bei einem Vertrag im Anwendungsbereich des TNG, den der Verbraucher in den dauernd
    benützten Geschäftsräumen des Unternehmers (oder an seinem Messestand) abgegeben hat, besteht das TNG-Rücktrittsrecht, das
    Rücktrittsrecht nach § 3 KSchG aber nicht (ohne Verstoß gegen die GewO nach Abs 5). Hier unterscheidet der Ort der
    Erklärung die beiden Rechte. -/
theorem tng_recht_ohne_kschg_in_geschaeftsraeumen (v : Begriffe.Vertrag) (g : KSchG.Ruecktritt.Geschaeft)
    (b : Bool) (h : Begriffe.imAnwendungsbereich v = true) (ho : g.ort = .geschaeftsraeume)
    (hg : g.gewOVerstoss = false) :
    tngRuecktrittsrecht v = true ∧
      KSchG.Ruecktritt.hatRuecktrittsrecht (kschgGeschaeft v g b false) = false := by
  refine ⟨h, ?_⟩
  have ho' : (kschgGeschaeft v g b false).ort = .geschaeftsraeume := ho
  have hg' : (kschgGeschaeft v g b false).gewOVerstoss = false := hg
  simp [KSchG.Ruecktritt.hatRuecktrittsrecht, ho', hg']

/-! ## Die Fristen im Vergleich -/

/-- Die KSchG-Lage zu einer TNG-Lage: Vertragstag ist der Tag des Abschlusses, es werden keine Waren geliefert, `urkunde` ist
    der Tag, an dem der Verbraucher eine Urkunde mit Belehrung nach § 3 Abs 1 Satz 3 KSchG erhält (`none`: nie). -/
def kschgLage (f : TNG.Ruecktritt.Fristlage) (urkunde : Option Datum) : KSchG.Ruecktritt.Fristlage :=
  { vertragstag := f.abschluss.toTag, urkundeTag := urkunde.map Datum.toTag }

/-- Letzter Tag, an dem der Rücktritt nach § 3 KSchG abgesendet werden kann (§ 3 Abs 1, Abs 4; Tagesmodell von
    `KSchG.Ruecktritt.fristende` mit 365 Tagen für zwölf Monate, vor jeder Verschiebung über freie Tage). -/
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

/-- Der Abstand 273 aus `ohne_information_kschg_laenger` wird erreicht: Abschluss und Dokument am 1. März 2027, das Rücktrittsformular
    am selben Tag, die Informationen nie. Die drei Monate enden am 1. Juni 2027 (92 Tage), das Ende der TNG-Frist 14 Tage danach
    (106 Tage nach dem Abschluss), die KSchG-Frist 379 Tage nach dem Abschluss. -/
def ohneInformationen : TNG.Ruecktritt.Fristlage :=
  { abschluss := ⟨2027, 3, 1⟩, dokument := ⟨2027, 3, 1⟩, informationen := none,
    ruecktrittsformular := some ⟨2027, 3, 1⟩ }

theorem beispiel_abstand_273 :
    TNG.Ruecktritt.endeKumulativ ohneInformationen.lage = ohneInformationen.abschluss.toTag + 106 ∧
    kschgEnde ohneInformationen none = ohneInformationen.abschluss.toTag + 379 ∧
    TNG.Ruecktritt.endeKumulativ ohneInformationen.lage + 273 = kschgEnde ohneInformationen none := by decide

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

/-- Letzter Tag der Rücktrittserklärung. `tngEnde`: Ende nach §§ 8, 9 TNG; `kschg`: Ende nach § 3 Abs 1 KSchG, wenn dieses Recht
    besteht (`none`: besteht nicht). `kschgVerdraengt`: Verdrängt das TNG als das speziellere Gesetz das Recht nach § 3 KSchG?
    (Wertung, kein Wortlaut und keine Entscheidung im RIS; `ja`: nur das TNG-Ende, `nein`: das spätere der beiden Enden.)
    Bei `offen` steht das Ende fest, wenn das KSchG-Ende nicht nach dem TNG-Ende liegt, sonst bleibt es offen. -/
def gesamtende (kschgVerdraengt : Wertung.Wertung) (tngEnde : Nat) (kschg : Option Nat) : Ausgang :=
  match kschg with
  | none => .am tngEnde
  | some k =>
    match kschgVerdraengt with
    | .ja => .am tngEnde
    | .nein => .am (max tngEnde k)
    | .offen => if k ≤ tngEnde then .am tngEnde else .offen

/-- **Satz (feststehend schlägt offen):** Liegt das KSchG-Ende nicht nach dem TNG-Ende (oder besteht das Recht nicht), steht das
    Ende fest, wie auch die Wertung steht. -/
theorem feststehend_schlaegt_offen (w : Wertung.Wertung) (t : Nat) (kschg : Option Nat)
    (h : ∀ k, kschg = some k → k ≤ t) : gesamtende w t kschg = .am t := by
  cases kschg with
  | none => rfl
  | some k =>
    have hk := h k rfl
    cases w <;> simp [gesamtende, hk, Nat.max_eq_left]

/-- **Satz (wann offen):** Das Ende ist offen genau dann, wenn die Wertung offen ist, das KSchG-Recht besteht und sein Ende nach
    dem TNG-Ende liegt. -/
theorem gesamtende_offen_gdw (w : Wertung.Wertung) (t : Nat) (kschg : Option Nat) :
    gesamtende w t kschg = .offen ↔ w = .offen ∧ ∃ k, kschg = some k ∧ t < k := by
  cases kschg with
  | none => simp [gesamtende]
  | some k => cases w <;> by_cases hk : k ≤ t <;> simp [gesamtende, hk] <;> omega

/-- **Satz (nie vor dem TNG-Ende):** Welche Wertung auch gilt, das Ende liegt nie vor dem Ende nach dem TNG. Das folgt aus dem
    Fortbestand des Rücktrittsrechts nach §§ 8, 9 TNG neben § 3 KSchG, nicht aus § 1 Abs 2 TNG (der betrifft nachteilige Vereinbarungen). -/
theorem gesamtende_nie_vor_tng (w : Wertung.Wertung) (t : Nat) (kschg : Option Nat) (e : Nat)
    (h : gesamtende w t kschg = .am e) : t ≤ e := by
  cases kschg with
  | none => simp [gesamtende] at h; omega
  | some k => cases w <;> by_cases hk : k ≤ t <;> simp_all [gesamtende] <;> omega

/-- **Satz (Monotonie):** Entscheidet man die offene Frage, verfeinert sich das Ergebnis. -/
theorem gesamtende_monoton (t : Nat) (kschg : Option Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung.Wertung => gesamtende w t kschg) := by
  intro a a' h
  show gesamtende a t kschg = Ausgang.offen ∨ gesamtende a t kschg = gesamtende a' t kschg
  have h : a = Wertung.Wertung.offen ∨ a = a' := h
  rcases h with h | h
  · subst h
    cases kschg with
    | none => cases a' <;> simp [gesamtende]
    | some k => cases a' <;> by_cases hk : k ≤ t <;> simp [gesamtende, hk]
  · subst h; exact Or.inr rfl

/-- **Satz (Exaktheit):** Ist das Ende offen, gibt es zwei Entscheidungen der Wertung mit verschiedenen bestimmten Enden (`ja`:
    das TNG-Ende, `nein`: das spätere KSchG-Ende). Offen ist das Ende also nur, weil die Frage wirklich etwas ändert. -/
theorem gesamtende_exakt (t : Nat) (kschg : Option Nat) :
    Grundlagen.WertungSchnittstelle.Exakt (fun w : Wertung.Wertung => gesamtende w t kschg) := by
  intro a ha
  have ho : gesamtende a t kschg = .offen := by
    exact Classical.byContradiction fun hne => ha hne
  obtain ⟨hw, k, hk, htk⟩ := (gesamtende_offen_gdw a t kschg).1 ho
  subst hw
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
  · show gesamtende .ja t kschg ≠ Ausgang.offen
    subst hk; simp [gesamtende]
  · show gesamtende .nein t kschg ≠ Ausgang.offen
    subst hk; simp [gesamtende]
  · show ¬ (gesamtende .ja t kschg = Ausgang.offen ∨ gesamtende .ja t kschg = gesamtende .nein t kschg)
    subst hk
    simp [gesamtende]
    omega

/-! ## Beispiel: Verkaufsveranstaltung im Urlaub -/

/-- Ein Teilzeitnutzungsvertrag über zehn Jahre (Beginn 1. Jänner 2027, letzter Tag 31. Dezember 2036). -/
def zehnJahre : Begriffe.Vertrag := { Begriffe.jahresvertrag with letzterTag := ⟨2036, 12, 31⟩ }

/-- Abschluss bei einer Verkaufsveranstaltung im Hotel, also außerhalb der Geschäftsräume des Unternehmers, mit
    Besprechungen, vom Unternehmer eingeladen, ohne Bagatelle. -/
def hotelVerkauf : KSchG.Ruecktritt.Geschaeft :=
  { verbrauchergeschaeft := true, ort := .ausserhalb, entgeltCent := 1500000 }

example : Begriffe.imAnwendungsbereich zehnJahre = true := by decide

/-- Hotelverkauf: Das FAGG gilt nicht, das TNG-Recht besteht, und das Recht nach § 3 KSchG ist nach dem Wortlaut nicht durch
    Z 4 gesperrt, auch wenn der Vertrag ohne Z 9 ein Auswärtsgeschäft nach dem FAGG wäre. -/
example :
    unterFagg zehnJahre true = false ∧ tngRuecktrittsrecht zehnJahre = true ∧
    KSchG.Ruecktritt.hatRuecktrittsrecht (kschgGeschaeft zehnJahre hotelVerkauf true false) = true := by decide

/-- Dasselbe Geschäft, aber ein Vertrag über nur ein Jahr (nicht im Anwendungsbereich des TNG): Gilt das FAGG, hat der Verbraucher
    nach § 3 KSchG kein Recht, nach dem FAGG aber eines (hier nur der Merker für Z 4). -/
example :
    unterFagg Begriffe.jahresvertrag true = true ∧
    KSchG.Ruecktritt.hatRuecktrittsrecht (kschgGeschaeft Begriffe.jahresvertrag hotelVerkauf true false) = false := by decide

/-- Im Beispiel `ohneInformationen` (Informationen nie erhalten, keine Urkunde nach § 3 Abs 1 KSchG): Das Ende nach dem TNG ist
    der 106. Tag nach dem Abschluss, das nach dem KSchG der 379. Ist offen, ob das TNG das Recht nach § 3 KSchG verdrängt, ist
    das Ende offen; wird die Frage entschieden, steht es fest. Hat der Verbraucher eine Urkunde mit Belehrung am Abschlusstag
    erhalten, liegt das KSchG-Ende nicht nach dem TNG-Ende, und das Ende steht auch bei offener Frage fest. -/
example :
    let t := TNG.Ruecktritt.endeKumulativ ohneInformationen.lage
    let k := kschgEnde ohneInformationen none
    gesamtende .offen t (some k) = .offen ∧
    gesamtende .ja t (some k) = .am (ohneInformationen.abschluss.toTag + 106) ∧
    gesamtende .nein t (some k) = .am (ohneInformationen.abschluss.toTag + 379) ∧
    gesamtende .offen t (some (kschgEnde ohneInformationen (some ⟨2027, 3, 1⟩))) = .am t := by decide

end AustrianLawLean.TNG.Abgrenzung

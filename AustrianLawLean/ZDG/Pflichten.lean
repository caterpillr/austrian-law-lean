import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Zivildienst: Geheimhaltung, Haftung und außerordentliche Beschwerde (§§ 23, 24, 36, 37 ZDG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 23 (`NOR40270923`),
§ 24 (`NOR12061644`), § 36 (`NOR12061659`), § 37 (`NOR40154824`).

Zitate:
* **§ 23 Abs 1 ZDG:** „Sie hat mindestens der Zeit zu entsprechen, während welcher Personen, die bei der Einrichtung mit im wesentlichen
  gleichartigen Dienstleistungen beschäftigt sind, zu Arbeitsleistungen herangezogen werden.“
* **§ 23 Abs 2 ZDG:** „Die Zivildienstleistenden sind zur Geheimhaltung über alle ihnen ausschließlich aus ihrer Dienstleistung gemäß § 3 Abs.
  1 bis 3 bekannt gewordenen Tatsachen verpflichtet, soweit und solange dies aus den in § 6 Abs. 1 des Informationsfreiheitsgesetzes –
  IFG, BGBl. I Nr. 5/2024, genannten Gründen erforderlich und verhältnismäßig ist.“
* **§ 23 Abs 4 ZDG:** „Nach vollständiger Ableistung des ordentlichen Zivildienstes geht das Zivildienstabzeichen in das Eigentum des
  Zivildienstpflichtigen über; bei vorzeitiger Beendigung des ordentlichen Zivildienstes ist es der Zivildienstserviceagentur unverzüglich zu
  übermitteln.“
* **§ 24 Abs 1 ZDG:** „so haftet er, wenn er in Vollziehung der Gesetze gehandelt hat, nach dem Organhaftpflichtgesetz, BGBl. Nr.
  181/1967, sonst nach dem Dienstnehmerhaftpflichtgesetz“; **Abs 2:** „Ist der Zivildienstleistende nicht einer Einrichtung des Bundes
  zugewiesen, so richtet sich die Pflicht zum Ersatz eines Schadens, den er bei Erbringung der Dienstleistung dem Bund zufügt, nach dem
  Organhaftpflichtgesetz.“
* **§ 36 ZDG:** „Im Falle des Ablebens eines Zivildienstleistenden in Ausübung seines Dienstes trägt der Bund die notwendigen
  Bestattungskosten“
* **§ 37 Abs 1 ZDG:** „wenn die vorangegangene Streitschlichtung bei der Schlichtungsstelle gemäß § 55 Abs. 4 erfolglos geblieben ist.“
  **Abs 1a:** „Das Recht zur Einbringung einer Beschwerde gemäß Abs. 1 erlischt ein Jahr nach Kenntnis des Beschwerdegrundes durch den
  Beschwerdeführer, jedenfalls aber zwei Jahre nach Wegfall des Beschwerdegrundes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 23 Abs 2 (Geheimhaltung nur soweit erforderlich und verhältnismäßig) seit 1. September 2025 (§ 76c Abs 40); § 37 seit 1. Jänner 2014
(§ 76c Abs 30); § 24 und § 36 gelten in dieser Fassung seit 24. Dezember 1986. Die Funktionen geben für frühere Zeitpunkte
`none` oder `offen`. Dienstantritt (§ 22 Abs 1a) und Ablehnen einer Weisung (§ 22 Abs 2) stehen in `ZDG.Zuweisung.zuBeheben` und
`ZDG.Strafen.ablehnenDarf`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (Rechtssätze im RIS): VwGH und OGH zu ZDG §§ 23, 24 und 37, kein Treffer.

## Befunde

* **Wer beim Bund zugewiesen ist, haftet dem Bund nach Abs 1 (`haftung_bund`):** Gegenüber dem Bund gilt außerhalb von Einrichtungen des
  Bundes immer das Organhaftpflichtgesetz, auch wenn nicht in Vollziehung der Gesetze gehandelt wurde; in Einrichtungen des Bundes ist der
  Bund der Rechtsträger, und es hängt an der Vollziehung.
* **Nach zwei Jahren hilft auch späte Kenntnis nicht (`beschwerde_zwei_jahre`):** Zum Beispiel: Nach dem Wegfall des Beschwerdegrundes endet das Recht
  spätestens nach zwei Jahren, auch wenn die Jahresfrist ab Kenntnis noch liefe.

## Nicht modelliert

* **§ 22** (Antritt und Weisungen in `ZDG.Zuweisung` und `ZDG.Strafen`; die übrigen Absätze dort begründet ausgelassen) und **§ 22a**
  (Ausbildungsmodul „Staat und Recht“).
* **§ 23 Abs 1 Sätze 3 und 4** (Schlafruhe, Verordnungsermächtigung), **Abs 2 Satz 2** als eigene Pflicht (Dienst- und
  Betriebsgeheimnisse auch nach dem Ausscheiden; `geheimzuhalten` führt ihn nur als Vorbehalt), **Abs 3** (Unterkunft), **Abs 5** (Ausnahme vom ArbVG), Abs 4 im Übrigen (Tragepflicht, Missbrauch, Verordnung).
* **§ 23c** (Meldepflichten bei Krankheit) steht in `ZDG.Dienstfreistellung`; § 24a (besondere Hilfeleistungen nach dem GehG), § 37
  Abs 2 (Verfahren des Beirats), § 37a (ordentliche Beschwerde, Verordnung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 23, 24, 36, 37 ZDG | `haftung_bund`, `beschwerde_zwei_jahre`

namespace AustrianLawLean.ZDG.Pflichten

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-! ## § 23: Dienstzeit, Geheimhaltung, Dienstabzeichen -/

/-- § 23 in dieser Fassung: seit 1. September 2025. -/
def seitDienstpflichten2025 : Datum := ⟨2025, 9, 1⟩

/-- § 23 Abs 1 Satz 2: Die Dienstzeit unterschreitet nicht die der gleichartig Beschäftigten (Minuten je Woche).
    @key 10005603/p23/abs1/satz2
    @nicht-modelliert 10005603/p23/abs1/satz1: Verweis auf die Einrichtungsordnung für die Dienstzeit; keine Zahl.
    @nicht-modelliert 10005603/p23/abs1/satz3: Mindestmaß an Schlaf ohne Zahl.
    @nicht-modelliert 10005603/p23/abs1/satz4: Verordnungsermächtigung.
    @nicht-modelliert 10005603/p23/abs4/satz1: Ausfolgung des Abzeichens durch die Zivildienstserviceagentur.
    @nicht-modelliert 10005603/p23/abs4/satz2: Tragepflicht während des Einsatzes.
    @nicht-modelliert 10005603/p23/abs4/satz4: Verbot der missbräuchlichen Verwendung und Veräußerung.
    @nicht-modelliert 10005603/p23/abs4/satz6: Angaben auf dem Abzeichen; ohne Rechtsfolge für den Zivildienstleistenden.
    @nicht-modelliert 10005603/p23/abs4/satz7: Verordnungsermächtigung zur Gestaltung. -/
def dienstzeitMindestensErfuellt (am : Datum) (dienstMinuten vergleichMinuten : Nat) : Option Bool :=
  if Datum.lt am seitDienstpflichten2025 then none else some (decide (vergleichMinuten ≤ dienstMinuten))

/-- § 23 Abs 2 Satz 1 mit Vorbehalt des Satz 2: Geheim zu halten ist, was ausschließlich aus der Dienstleistung bekannt wurde,
    soweit und solange aus den Gründen des § 6 Abs 1 IFG erforderlich und verhältnismäßig. Satz 2 verlangt, Dienst- und
    Betriebsgeheimnisse auch nach dem Ausscheiden zu bewahren, ohne diese Einschränkung zu wiederholen: Ist die Tatsache ein
    solches Geheimnis oder ist das offen (`dienstgeheimnis`), gibt die Funktion nie ein sicheres `nein`, sondern `offen`
    (**Lesart**: wie sich Satz 2 zur Einschränkung des Satz 1 verhält, ist nicht entschieden). `none` vor dem 1. September 2025.
    @key 10005603/p23/abs2/satz1
    @nicht-modelliert 10005603/p23/abs3: Pflicht zum Bezug einer zugewiesenen Unterkunft; keine Rechenregel.
    @nicht-modelliert 10005603/p23/abs5: Ausnahme vom Arbeitsverfassungs- und Personalvertretungsrecht.
    @nicht-modelliert 10005603/p23/abs2/satz2: Eigene Pflicht zu Dienst- und Betriebsgeheimnissen; hier nur als Vorbehalt (`offen`). -/
def geheimzuhalten (am : Datum) (nurAusDienst erforderlich verhaeltnismaessig dienstgeheimnis : Wertung) : Option Wertung :=
  if Datum.lt am seitDienstpflichten2025 then none
  else some (Wertung.oder (Wertung.und nurAusDienst (Wertung.und erforderlich verhaeltnismaessig))
    (match dienstgeheimnis with | .nein => .nein | _ => .offen))

/-- § 23 Abs 4: Was mit dem Zivildienstabzeichen am Ende geschieht. -/
inductive Abzeichen where
  /-- Es geht in das Eigentum über. -/
  | eigentum
  /-- Es ist unverzüglich an die Zivildienstserviceagentur zu übermitteln. -/
  | zurueck
  deriving DecidableEq, Repr

/-- § 23 Abs 4 Satz 3: nach vollständiger Ableistung Eigentum, bei vorzeitiger Beendigung Rückgabe.
    @key 10005603/p23/abs4/satz3 -/
def abzeichenAmEnde (am : Datum) (vollstaendigGeleistet : Bool) : Option Abzeichen :=
  if Datum.lt am seitDienstpflichten2025 then none else some (if vollstaendigGeleistet then .eigentum else .zurueck)

/-- § 23 Abs 4 Satz 5: Neuer kostenloser Anspruch nur, wenn das Abzeichen während des Zivildienstes nachweisbar unverschuldet
    unbrauchbar geworden, gestohlen oder verloren ist. „Nur dann, wenn“ ist notwendig: fehlt es, `nein`, sonst `offen`.
    @key 10005603/p23/abs4/satz5 -/
def neuesAbzeichenKostenlos (am : Datum) (waehrendDienst : Bool) (nachweisbarUnverschuldet : Wertung) : Wertung :=
  if Datum.lt am seitDienstpflichten2025 then .offen else
  match Wertung.und (Wertung.ofBool waehrendDienst) nachweisbarUnverschuldet with
  | .nein => .nein
  | _ => .offen

/-! ## § 24: Haftung für Schäden -/

/-- Wer geschädigt ist. -/
inductive Geschaedigt where
  /-- Der Rechtsträger der Einrichtung. -/
  | rechtstraeger
  | bund
  /-- Ein Dritter. -/
  | dritter
  deriving DecidableEq, Repr

/-- Welches Gesetz die Haftung regelt. -/
inductive Haftungsrecht where
  | organhaftpflicht | dienstnehmerhaftpflicht | amtshaftung
  /-- Dienstnehmerhaftpflichtgesetz nur im Verhältnis zwischen Zivildienstleistendem und Rechtsträger. -/
  | dienstnehmerhaftpflichtInnen
  deriving DecidableEq, Repr

/-- § 24 Abs 1: gegenüber dem Rechtsträger. -/
def haftungRechtstraeger : Wertung → Option Haftungsrecht
  | .ja => some .organhaftpflicht
  | .nein => some .dienstnehmerhaftpflicht
  | .offen => none

/-- §§ 24 und 36 in dieser Fassung: seit 24. Dezember 1986. -/
def seitHaftung1986 : Datum := ⟨1986, 12, 24⟩

/-- § 24: anwendbares Haftungsrecht. `beiDienstleistung`: der Schaden entstand bei Erbringung der Dienstleistung (sonst regelt § 24
    nichts, `none`); `vollziehung`: in Vollziehung der Gesetze gehandelt; `einrichtungBund`: zugewiesen an eine Einrichtung des Bundes (dann
    ist der Bund der Rechtsträger, Abs 1). Gegenüber einem Dritten: in Vollziehung Amtshaftungsgesetz, sonst im Verhältnis zum Rechtsträger
    Dienstnehmerhaftpflichtgesetz. `none` auch, wenn die Vollziehung offen ist und es darauf ankommt.
    @key 10005603/p24/abs1
    @key 10005603/p24/abs2
    @key 10005603/p24/abs3 -/
def haftung (am : Datum) (beiDienstleistung : Bool) (g : Geschaedigt) (vollziehung : Wertung) (einrichtungBund : Bool) : Option Haftungsrecht :=
  if Datum.lt am seitHaftung1986 ∨ !beiDienstleistung then none
  else match g with
    | .rechtstraeger => haftungRechtstraeger vollziehung
    | .bund => if einrichtungBund then haftungRechtstraeger vollziehung else some .organhaftpflicht
    | .dritter => match vollziehung with
      | .ja => some .amtshaftung
      | .nein => some .dienstnehmerhaftpflichtInnen
      | .offen => none

/-! ## § 36: Bestattungskosten -/

/-- § 36: Der Bund trägt die notwendigen Bestattungs- und Überführungskosten beim Ableben in Ausübung des Dienstes. Für andere Todesfälle
    sagt § 36 nichts: `offen`, nie `nein`.
    @key 10005603/p36 -/
def bestattungTraegtBund (am : Datum) (inAusuebungDesDienstes : Wertung) : Wertung :=
  if Datum.lt am seitHaftung1986 then .offen else
  match inAusuebungDesDienstes with
  | .ja => .ja
  | _ => .offen

/-! ## § 37: Außerordentliche Beschwerde -/

/-- § 37 in dieser Fassung: seit 1. Jänner 2014. -/
def seitBeschwerde2014 : Datum := ⟨2014, 1, 1⟩

/-- § 37 Abs 1 und 1a: Kann die außerordentliche Beschwerde am Tag `tag` noch eingebracht werden? Ohne erfolglose Schlichtung nie.
    Erloschen ein Jahr nach Kenntnis, jedenfalls zwei Jahre nach Wegfall (`wegfall`, `none`: noch nicht weggefallen). Ob sich das Ende an
    einem freien Tag verschiebt, ordnet der Text nicht an: Beide Enden werden gerechnet (rechnerisch und nach `regel`), dazwischen `offen`.
    Berührt eine Frist das Frühjahr 2020, bleibt sie bis zum verlängerten Ende `offen`. `none` vor dem 1. Jänner 2014.
    @key 10005603/p37/abs1
    @key 10005603/p37/abs1a
    @nicht-modelliert 10005603/p37/abs2: Aufgaben des Beirats bei der Prüfung; Verfahren. -/
def beschwerdeRechtzeitig (regel : Regel) (k : Fristkalender) (schlichtungErfolglos : Bool) (kenntnis : Datum) (wegfall : Option Datum)
    (tag : Datum) : Option Wertung :=
  if Datum.lt tag seitBeschwerde2014 then none
  else if !schlichtungErfolglos then some .nein
  else if kenntnis.jahr < 2000 ∨ (wegfall.map (·.jahr)).getD 2000 < 2000 then some .offen
  else
    let beide (t : Nat) : Ende := Ende.aus t (regel.ende k t).spaet
    let grenze (start ende : Datum) : Wertung :=
      GrundverkehrFrist.offenBis ((beide ende.toTag).rechtzeitig tag.toTag)
        (GrundverkehrFrist.beruehrt2020 start (GrundverkehrFrist.spaetestesEnde ende))
        (GrundverkehrFrist.endeAvgOderArt5 (GrundverkehrFrist.verlaengertAntrag start ende)) tag
    let jahr := grenze kenntnis (kenntnis.plusJahre 1)
    some <| match wegfall with
      | none => jahr
      | some w => Wertung.und jahr (grenze w (w.plusJahre 2))

/-! ## Sätze -/

example : dienstzeitMindestensErfuellt ⟨2026, 1, 1⟩ 2400 2400 = some true ∧ dienstzeitMindestensErfuellt ⟨2026, 1, 1⟩ 2399 2400 = some false ∧
    dienstzeitMindestensErfuellt ⟨2025, 8, 31⟩ 2400 2400 = none := by decide

/-- Satz 1 allein: nein, wenn es nicht verhältnismäßig ist und kein Dienst- oder Betriebsgeheimnis vorliegt; mit einem solchen
    (auch offen) offen; feststehend nach Satz 1 ja. -/
theorem geheimnis_vorbehalt_satz2 :
    geheimzuhalten ⟨2025, 9, 1⟩ .ja .ja .nein .nein = some .nein ∧ geheimzuhalten ⟨2025, 8, 31⟩ .ja .ja .ja .nein = none ∧
    geheimzuhalten ⟨2026, 1, 1⟩ .ja .ja .ja .nein = some .ja ∧ geheimzuhalten ⟨2026, 1, 1⟩ .nein .ja .ja .nein = some .nein ∧
    geheimzuhalten ⟨2026, 1, 1⟩ .ja .nein .ja .ja = some .offen ∧ geheimzuhalten ⟨2026, 1, 1⟩ .ja .ja .nein .offen = some .offen ∧
    geheimzuhalten ⟨2026, 1, 1⟩ .ja .ja .ja .ja = some .ja := by decide

example : abzeichenAmEnde ⟨2026, 1, 1⟩ true = some .eigentum ∧ abzeichenAmEnde ⟨2026, 1, 1⟩ false = some .zurueck ∧
    abzeichenAmEnde ⟨2025, 8, 31⟩ true = none ∧ neuesAbzeichenKostenlos ⟨2026, 1, 1⟩ true .ja = .offen ∧
    neuesAbzeichenKostenlos ⟨2026, 1, 1⟩ false .ja = .nein ∧ neuesAbzeichenKostenlos ⟨2025, 8, 31⟩ false .ja = .offen := by decide

/-- Befund: Gegenüber dem Bund gilt außerhalb von Bundeseinrichtungen immer das Organhaftpflichtgesetz; in Bundeseinrichtungen richtet
    es sich nach der Vollziehung. -/
theorem haftung_bund (v : Wertung) :
    haftung ⟨2026, 1, 1⟩ true .bund v false = some .organhaftpflicht ∧ haftung ⟨2026, 1, 1⟩ true .bund .nein true = some .dienstnehmerhaftpflicht ∧
      haftung ⟨2026, 1, 1⟩ true .bund .ja true = some .organhaftpflicht := by
  cases v <;> exact ⟨rfl, rfl, rfl⟩

/-- Bei Schäden Dritter kommt das Organhaftpflichtgesetz nie zur Anwendung. -/
theorem dritter_nie_organhaftpflicht (v : Wertung) (a b : Bool) : haftung ⟨2026, 1, 1⟩ a .dritter v b ≠ some .organhaftpflicht := by
  cases v <;> cases a <;> cases b <;> decide

example : haftung ⟨2026, 1, 1⟩ true .rechtstraeger .ja true = some .organhaftpflicht ∧ haftung ⟨2026, 1, 1⟩ true .rechtstraeger .offen false = none ∧
    haftung ⟨2026, 1, 1⟩ true .dritter .ja false = some .amtshaftung ∧ haftung ⟨2026, 1, 1⟩ true .dritter .nein false = some .dienstnehmerhaftpflichtInnen ∧
    haftung ⟨2026, 1, 1⟩ false .bund .ja false = none ∧ haftung ⟨1986, 12, 23⟩ true .bund .ja false = none := by decide

example : bestattungTraegtBund ⟨1986, 12, 24⟩ .ja = .ja ∧ bestattungTraegtBund ⟨1986, 12, 23⟩ .ja = .offen ∧
    bestattungTraegtBund ⟨2026, 1, 1⟩ .nein = .offen := by decide

/-- Befund: Die Zweijahresgrenze nach dem Wegfall sperrt auch dann, wenn die Jahresfrist ab Kenntnis noch liefe. -/
theorem beschwerde_zwei_jahre :
    beschwerdeRechtzeitig .art5 kalender2026 true ⟨2026, 6, 1⟩ (some ⟨2024, 6, 2⟩) ⟨2026, 6, 2⟩ = some .ja ∧
      beschwerdeRechtzeitig .art5 kalender2026 true ⟨2026, 6, 1⟩ (some ⟨2024, 6, 2⟩) ⟨2026, 6, 3⟩ = some .nein ∧
      beschwerdeRechtzeitig .art5 kalender2026 true ⟨2026, 6, 1⟩ none ⟨2027, 6, 1⟩ = some .ja ∧
      beschwerdeRechtzeitig .art5 kalender2026 true ⟨2026, 6, 1⟩ none ⟨2027, 6, 2⟩ = some .nein ∧
      beschwerdeRechtzeitig .art5 kalender2026 false ⟨2026, 6, 1⟩ none ⟨2026, 7, 1⟩ = some .nein ∧
      beschwerdeRechtzeitig .art5 kalender2026 true ⟨2012, 6, 1⟩ none ⟨2013, 6, 1⟩ = none ∧
      beschwerdeRechtzeitig .art5 kalender2026 true ⟨2019, 4, 1⟩ none ⟨2020, 4, 15⟩ = some .offen ∧
      beschwerdeRechtzeitig .art5 kalender2026 true ⟨2019, 3, 21⟩ none ⟨2020, 4, 15⟩ = some .offen := by
  decide +kernel

/-- Endet die Frist an einem Samstag (20. Juni 2026), ist der folgende Montag offen. -/
example : beschwerdeRechtzeitig .art5 kalender2026 true ⟨2025, 6, 20⟩ none ⟨2026, 6, 22⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.ZDG.Pflichten

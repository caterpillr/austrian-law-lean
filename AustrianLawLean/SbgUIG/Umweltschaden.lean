import AustrianLawLean.Umwelthaftung.Anwendung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger UUIG, 4. Abschnitt: Vermeidung und Sanierung von Umweltschäden (§§ 35 bis 43)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Umweltschutz- und Umweltinformationsgesetz (Gesetzesnummer 20000403), geltende Fassung am
31. Dezember 2026 (LGBl. Nr. 59/2005, zuletzt geändert durch LGBl. Nr. 143/2026). Der 4. Abschnitt stammt aus LGBl. Nr. 45/2010.
Dokumente: § 35 (`LSB40021748`), § 36 (`LSB40013243`), § 37 (`LSB40011632`), § 38 (`LSB40011633`), § 39 (`LSB40011634`), § 41 (`LSB40011636`), § 42 (`LSB40024896`), § 43 (`LSB40015864`), § 52 (`LSB40032335`).

## Zitate (wörtlich, RIS)

* **§ 35 Abs 1 Z 1 lit b:** „wenn der Betreiber vorsätzlich oder fahrlässig gehandelt hat“
* **§ 35 Abs 2 Z 8:** „Emissionen, Vorfälle, Ereignisse oder Tätigkeiten, die mehr als 30 Jahre zurückliegen.“
* **§ 36 Z 2:** „berufliche Tätigkeit: jede im Anhang 2 angeführte Tätigkeit“
* **§ 39 Abs 3:** „Die Ersatzansprüche sind bei sonstigem Verlust binnen drei Monaten nach dem Tag, an dem der Betroffene von dem Schaden
  Kenntnis erlangt hat, bei der Behörde (§ 43 Abs. 1) geltend zu machen.“
* **§ 41 Abs 5 Z 1:** „wenn er den Anlagen oder Maßnahmen, von denen die Schädigung ausgeht, zugestimmt oder sie freiwillig geduldet und ihm
  zumutbare Abwehrmaßnahmen unterlassen hat“
* **§ 43 Abs 4 Z 2:** „innerhalb von zwei Wochen ab der erstmaligen Veröffentlichung gemäß Abs 3 Z 1 oder ab einer Verständigung gemäß Abs 3 Z 3“
* **§ 52 Abs 3:** „treten mit 1. Juli 2010 in Kraft“

## Geltungsbeginn

* §§ 35 bis 47: 1. Juli 2010 (§ 52 Abs 3); § 52 Abs 4 schließt Schäden aus früheren Emissionen und aus Tätigkeiten aus, die vorher
  unzweifelhaft beendet waren (`abschnitt4`, gemessen wie in `AustrianLawLean.Umwelthaftung.anwendung`).
* § 35 Abs 1 und 2 (Fassung 1. Juli 2010 bis 22. November 2018, `LSB40011630`) und § 43 Abs 4 (Fassung 1. Juli 2010 bis
  31. Dezember 2013, `LSB40011638`) sind in den hier modellierten Teilen gleich wie die geltenden; `abschnitt4` und
  `erklaerungRechtzeitig` gelten ab 1. Juli 2010.
* § 42 Abs 2 gilt in der Fassung LGBl. Nr. 33/2021 seit 7. April 2021 (kundgemacht am 6. April 2021, § 52 Abs 12). Die frühere
  Fassung ist nicht gelesen; `umweltbeschwerde` antwortet für frühere Tage mit `offen`.

## Lesarten

* **Erheblichkeit** ist vorausgesetzt: Eine Schädigung im Sinn des § 36 Z 14 und 15 verlangt ein erhebliches Gesundheitsrisiko bzw.
  erhebliche nachteilige Auswirkungen; das prüft das Modell nicht.
* **Einlangen** (§§ 39 Abs 3, 43 Abs 4): Die Postlaufzeit (§ 33 Abs 3 AVG) ist nicht gerechnet.
* **Berufliche Tätigkeit.** § 36 Z 2 nennt nur die im Anhang 2 angeführten Tätigkeiten „beruflich“, § 35 Abs 1 Z 1 lit b spricht aber von
  einer „anderen als im Anhang 2 angeführten beruflichen Tätigkeit“. Nach dem Wortlaut der Begriffsbestimmung hätte lit b keinen Fall. Das
  Modell folgt der besonderen Regel lit b (`tatbestand35`); der Unterschied steht in `tatbestand35_woertlich`.
* **30 Jahre** (Z 8) werden bis zum Prüftag gemessen; der Wortlaut nennt keinen Bezugstag.
* **§ 41 Abs 5 Z 1** ist zweideutig: ‚zugestimmt oder geduldet und … unterlassen‘ kann die Zustimmung allein genügen lassen oder auch bei
  ihr die unterlassene Abwehr verlangen. Gehen die Lesarten auseinander, ist das Ergebnis `offen`.
* **§ 43 Abs 4 Z 2** nennt zwei Auslöser; führen sie zu verschiedenen Antworten, ist das Ergebnis `offen`.

## Rechtsprechung

VwGH, VfGH und OGH über den Kurztitel ‚UUIG Slbg‘ ohne Treffer, LVwG über die Norm ‚UUIG‘ zwei Entscheidungen, beide nicht zu den §§ 35 bis 43
(abgefragt am 30. Dezember 2026). Am 31. Dezember 2026 zusätzlich: VwGH und LVwG über die Norm ‚UUIG Slbg 2005‘ ohne Treffer; VwGH über die
Wörter des Gesetzestitels nur Ro 2018/10/0010 (Forstrecht, entscheidet keine Bestimmung dieses Gesetzes); LVwG Salzburg über dieselben
Wörter (ab 2014) acht Erkenntnisse, die nur die Umweltinformation (§§ 24 bis 31) oder das Umweltinformationsgesetz des Bundes betreffen.

## Befunde

* Für Bodenschäden gilt der Abschnitt nur bei den Tätigkeiten der Z 11 bis 13 des Anhangs 2; Verschulden ersetzt das nicht
  (`boden_ohne_verschulden`).
* Die Bewilligung nach Naturschutz-, Nationalpark-, Jagd- oder Fischereirecht (Z 7) schließt nur Schäden an Lebensräumen und Arten aus,
  nicht Bodenschäden (`bewilligung_nur_natur`).

## Nicht modelliert

* § 36 (übrige Begriffe), §§ 37 Abs 2, 4 und 5 und 38 Abs 2 und 6 bis 8 (Befugnisse der Behörde), § 39 Abs 1, 2 und 4
  (Duldung), § 40 (Sicherheitsleistung), § 41 Abs 4 und 6 bis 8, § 42 Abs 3 und 4, § 43 Abs 1 bis 3, 5 und 6,
  § 44.
-/
-- Modultabelle: §§ 35 bis 43 Salzburger UUIG: Umweltschäden (Anwendungsbereich, Pflichten, Kosten, Umweltbeschwerde) | `SbgUIG.Umweltschaden.tatbestand35_woertlich`

namespace AustrianLawLean.SbgUIG.Umweltschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 52 Abs 3: Inkrafttreten des 4. Abschnitts. -/
def inkrafttreten : Datum := ⟨2010, 7, 1⟩

/-- § 35 Abs 1: welches Gut geschädigt ist oder unmittelbar gefährdet wird. -/
inductive Schutzgut where
  /-- Z 1: natürliche Lebensräume und geschützte Arten. -/
  | natur
  /-- Z 2: Boden. -/
  | boden
  deriving DecidableEq, Repr

/-- Die Merkmale der Tätigkeit nach § 35 Abs 1. -/
structure Taetigkeit where
  /-- Tätigkeit des Anhangs 2. -/
  anhang2 : Wertung
  /-- Tätigkeit der Z 11 bis 13 des Anhangs 2. -/
  anhang2Z11bis13 : Wertung
  /-- Berufliche Tätigkeit. -/
  beruflich : Wertung
  /-- Der Betreiber hat vorsätzlich oder fahrlässig gehandelt. -/
  verschulden : Wertung

/-- § 35 Abs 1: Ist die Tätigkeit erfasst? Bei Natur genügt Anhang 2 (lit a) oder eine berufliche Tätigkeit mit Verschulden (lit b), beim Boden zählen nur die
    Z 11 bis 13 des Anhangs 2.
    @key 20000403/p35/abs1 -/
def tatbestand35 (s : Schutzgut) (t : Taetigkeit) : Wertung :=
  match s with
  | .natur => Wertung.und t.beruflich (Wertung.oder t.anhang2 t.verschulden)
  | .boden => Wertung.und t.anhang2Z11bis13 t.beruflich

/-- Gegenlesart: Gilt § 36 Z 2 wörtlich, ist nur eine Tätigkeit des Anhangs 2 „beruflich“, und lit b läuft leer. -/
def tatbestand35Woertlich (s : Schutzgut) (t : Taetigkeit) : Wertung :=
  match s with
  | .natur => t.anhang2
  | .boden => t.anhang2Z11bis13

/-- § 35 Abs 2 Z 1 bis 7 (Z 8 ist der zeitliche Teil). -/
structure Ausschluesse where
  /-- Z 1: nicht klar abgegrenzte Einwirkungen ohne feststellbaren Zusammenhang mit einzelnen Betreibern. -/
  diffus : Wertung
  /-- Z 2: bewaffnete Konflikte, Feindseligkeiten, Bürgerkriege, Aufstände. -/
  konflikt : Wertung
  /-- Z 3: außergewöhnliche, unabwendbare Naturereignisse. -/
  naturereignis : Wertung
  /-- Z 4: Hauptzweck Landesverteidigung oder internationale Sicherheit. -/
  verteidigung : Wertung
  /-- Z 5: alleiniger Zweck Schutz vor Naturkatastrophen. -/
  katastrophenschutz : Wertung
  /-- Z 6: Atomhaftungsgesetz. -/
  atomhaftung : Wertung
  /-- Z 7: bewilligt und nicht über die im Verfahren festgestellten Auswirkungen hinaus. -/
  bewilligt : Wertung

/-- § 35 Abs 2: greift ein Ausschluss der Z 1 bis 7? Z 7 betrifft nur Lebensräume und Arten.
    @key 20000403/p35/abs2 -/
def ausschluss (s : Schutzgut) (a : Ausschluesse) : Wertung :=
  let b := Wertung.oder a.diffus (Wertung.oder a.konflikt (Wertung.oder a.naturereignis
    (Wertung.oder a.verteidigung (Wertung.oder a.katastrophenschutz a.atomhaftung))))
  match s with
  | .natur => Wertung.oder b a.bewilligt
  | .boden => b

/-- Ausgang der Frage, ob der 4. Abschnitt anzuwenden ist. -/
inductive Ergebnis where
  /-- § 52 Abs 4 Z 1: Emission vor dem 1. Juli 2010. -/
  | vorInkraft
  /-- § 52 Abs 4 Z 2: Tätigkeit vor dem 1. Juli 2010 unzweifelhaft beendet. -/
  | taetigkeitVorherBeendet
  /-- § 35 Abs 2 Z 8: mehr als 30 Jahre zurück. -/
  | aelterAls30Jahre
  /-- § 35 Abs 2 Z 1 bis 7. -/
  | ausgeschlossen
  /-- § 35 Abs 1: Tätigkeit nicht erfasst. -/
  | nichtErfasst
  /-- Der Abschnitt ist anzuwenden. -/
  | anzuwenden
  | offen
  deriving DecidableEq, Repr

/-- Sachliche Prüfung nach § 35: feststehende Ausschlüsse gehen vor offenen Wertungen. Vorausgesetzt ist ein Schaden oder eine unmittelbare
    Gefahr im Sinn des § 36, also mit der dort verlangten Erheblichkeit (Z 14 und 15). -/
def sachlich (s : Schutzgut) (t : Taetigkeit) (a : Ausschluesse) : Ergebnis :=
  match ausschluss s a, tatbestand35 s t with
  | .ja, _ => .ausgeschlossen
  | _, .nein => .nichtErfasst
  | .nein, .ja => .anzuwenden
  | _, _ => .offen

/-- §§ 35 und 52 Abs 4: Ist der 4. Abschnitt auf den Schaden oder die unmittelbare Gefahr anzuwenden?
    @key 20000403/p52/abs4 -/
def abschnitt4 (s : Schutzgut) (t : Taetigkeit) (a : Ausschluesse) (z : AustrianLawLean.Umwelthaftung.Zeitfall) : Ergebnis :=
  match AustrianLawLean.Umwelthaftung.anwendung inkrafttreten z with
  | .nichtVorInkraft => .vorInkraft
  | .nichtTaetigkeitVorInkraftBeendet => .taetigkeitVorherBeendet
  | .nichtNach30Jahren => .aelterAls30Jahre
  | .zeitlichNichtAusgeschlossen => sachlich s t a
  | .offen =>
    match sachlich s t a with
    | .ausgeschlossen => .ausgeschlossen
    | .nichtErfasst => .nichtErfasst
    | _ => .offen

/-- § 37 Abs 1 Z 2 und § 38 Abs 1 Z 1: Muss der Betreiber die Behörde informieren? Bei eingetretenem Schaden immer, bei bloßer Gefahr
    nur, wenn die Vermeidungsmaßnahmen sie nicht abwenden.
    @key 20000403/p37/abs1/z2
    @key 20000403/p38/abs1/z1 -/
def informationspflicht (schadenEingetreten : Bool) (nichtAbwendbar : Wertung) : Wertung :=
  if schadenEingetreten then .ja else nichtAbwendbar

/-- § 38 Abs 5: Darf die Behörde von weiteren Sanierungsmaßnahmen absehen (Ermessen)? `ja`, wenn kein erhebliches Risiko mehr besteht
    oder die Kosten außer Verhältnis stehen.
    @key 20000403/p38/abs5 -/
def absehenDarf (keinRisikoMehr unverhaeltnismaessig : Wertung) : Wertung := Wertung.oder keinRisikoMehr unverhaeltnismaessig

/-- § 39 Abs 3: Ist der Ersatzanspruch des zur Duldung Verpflichteten rechtzeitig (drei Monate ab Kenntnis, sonst Verlust)? Vor dem
    1. Juli 2010 `offen`. Verschiebung am freien Tag und Frühjahr 2020 wie bei materiellrechtlichen Antragsfristen.
    @key 20000403/p39/abs3 -/
def ersatzRechtzeitig (kenntnis antrag : Datum) : Wertung :=
  if Datum.lt kenntnis inkrafttreten then .offen
  else AustrianLawLean.Grundlagen.GrundverkehrFrist.antragsfrist kenntnis (Datum.plusMonate kenntnis 3) antrag

/-- Nachweise des Betreibers nach § 41 Abs 2. -/
structure Nachweis where
  /-- Z 1: trotz geeigneter Sicherheitsvorkehrungen. -/
  vorkehrungen : Wertung
  /-- Z 1 lit a: verursacht durch eine Person, die nicht in seinem Auftrag tätig war. -/
  nichtImAuftrag : Wertung
  /-- Z 1 lit b: Einrichtungen nicht bestimmungsgemäß in Anspruch genommen. -/
  zweckwidrig : Wertung
  /-- Z 2: auf die Befolgung behördlicher Aufträge oder Anordnungen zurückzuführen. -/
  befolgung : Wertung
  /-- Z 2 Ausnahme: die Aufträge gingen auf Emissionen oder Vorfälle aus der Tätigkeit des Betreibers zurück. -/
  eigeneVerursachung : Wertung

/-- § 41 Abs 2: Trägt der Betreiber die Kosten nicht (`ja`)?
    @key 20000403/p41/abs2 -/
def kostenfrei (n : Nachweis) : Wertung :=
  Wertung.oder (Wertung.und n.vorkehrungen (Wertung.oder n.nichtImAuftrag n.zweckwidrig))
    (Wertung.und n.befolgung (Wertung.nicht n.eigeneVerursachung))

/-- § 41 Abs 1: Trägt der Betreiber den Kostenposten? Kosten eines administrativen Rechtsmittelverfahrens (`rechtsmittel`) nur, wenn er
    unterlegen ist; keine, wenn Abs 2 ihn befreit.
    @key 20000403/p41/abs1 -/
def betreiberTraegt (rechtsmittel : Bool) (unterlegen : Wertung) (n : Nachweis) : Wertung :=
  Wertung.und (Wertung.nicht (kostenfrei n)) (if rechtsmittel then unterlegen else .ja)

/-- § 41 Abs 3: Ersatz der dem Betreiber entstandenen Kosten unter den Voraussetzungen des Abs 2, soweit sie notwendig waren.
    @key 20000403/p41/abs3 -/
def ersatzDesBetreibers (notwendig : Wertung) (n : Nachweis) : Wertung := Wertung.und (kostenfrei n) notwendig

example : betreiberTraegt false .nein ⟨.nein, .nein, .nein, .nein, .nein⟩ = .ja ∧
    betreiberTraegt true .nein ⟨.nein, .nein, .nein, .nein, .nein⟩ = .nein ∧
    betreiberTraegt false .nein ⟨.ja, .ja, .nein, .nein, .nein⟩ = .nein := by decide
example : ersatzDesBetreibers .ja ⟨.ja, .ja, .nein, .nein, .nein⟩ = .ja ∧
    ersatzDesBetreibers .nein ⟨.ja, .ja, .nein, .nein, .nein⟩ = .nein := by decide

/-- § 41 Abs 5 Z 1, erste Lesart: Zustimmung genügt, bei bloßer Duldung zusätzlich unterlassene Abwehr. -/
def eigentuemerLesartA (zugestimmt geduldet unterlassen : Wertung) : Wertung :=
  Wertung.oder zugestimmt (Wertung.und geduldet unterlassen)

/-- Zweite Lesart: unterlassene Abwehr ist in jedem Fall verlangt. -/
def eigentuemerLesartB (zugestimmt geduldet unterlassen : Wertung) : Wertung :=
  Wertung.und (Wertung.oder zugestimmt geduldet) unterlassen

/-- § 41 Abs 5 Z 1: Haftet der Eigentümer der Liegenschaft ersatzweise? Nur bei Uneinbringlichkeit beim Betreiber.
    @key 20000403/p41/abs5 -/
def eigentuemerHaftet (uneinbringlich zugestimmt geduldet unterlassen : Wertung) : Wertung :=
  let a := eigentuemerLesartA zugestimmt geduldet unterlassen
  let b := eigentuemerLesartB zugestimmt geduldet unterlassen
  Wertung.und uneinbringlich (if a = b then a else .offen)

/-- § 41 Abs 5 Z 2: Haftet der Rechtsnachfolger des Eigentümers? Kenntnis oder Kennenmüssen.  Lesart: ‚deren Rechtsnachfolger‘ verlangt nicht, dass der Vorgänger selbst nach Z 1 haftet. -/
def nachfolgerHaftet (uneinbringlich kannte mussteKennen : Wertung) : Wertung :=
  Wertung.und uneinbringlich (Wertung.oder kannte mussteKennen)

/-- § 42 Abs 2: Wer eine Umweltbeschwerde erhebt. -/
inductive Beschwerdefuehrer where
  /-- Z 1: Person mit Gesundheitsschaden, Rechtsverletzung, erheblicher Nutzungseinschränkung oder ausreichendem Interesse. -/
  | person (gesundheit rechtVerletzt nurVerkehrswert nutzung interesse : Wertung)
  /-- Z 2: nach § 19 Abs 7 UVP-G 2000 anerkannte und in Salzburg befugte Umweltorganisation. -/
  | organisation (anerkanntUndBefugt : Wertung)
  /-- Z 3: Salzburger Landesumweltanwaltschaft. -/
  | umweltanwaltschaft
  /-- Z 4: Naturschutzbeauftragte für Schäden im örtlichen Wirkungsbereich. -/
  | naturschutzbeauftragte (imWirkungsbereich : Wertung)

/-- § 42 Abs 2: Beschwerdeberechtigung. Die bloße Möglichkeit einer Wertminderung ist keine Rechtsverletzung.
    @key 20000403/p42/abs2 -/
def berechtigt : Beschwerdefuehrer → Wertung
  | .person g r w n i =>
    Wertung.oder g (Wertung.oder (Wertung.und r (Wertung.nicht w)) (Wertung.oder n i))
  | .organisation a => a
  | .umweltanwaltschaft => .ja
  | .naturschutzbeauftragte b => b

/-- Ausgang nach § 42 Abs 5. -/
inductive Beschwerde where
  | zurueckweisen
  | abweisen
  /-- Keine Zurück- oder Abweisung: Verfahren nach § 42 Abs 4. -/
  | weiter
  | offen
  deriving DecidableEq, Repr

/-- § 42 Abs 5: Zurückweisen ohne Umweltschaden oder ohne Berechtigung, abweisen, wenn alle Sanierungsmaßnahmen getroffen sind.
    `stichtag` vor dem 7. April 2021 (Fassung des Abs 2): `offen`.
    @key 20000403/p42/abs1
    @key 20000403/p42/abs5 -/
def umweltbeschwerde (stichtag : Datum) (schaden : Wertung) (b : Beschwerdefuehrer) (allesGetroffen : Wertung) : Beschwerde :=
  if Datum.lt stichtag ⟨2021, 4, 7⟩ then .offen
  else match schaden, berechtigt b with
    | .nein, _ => .zurueckweisen
    | _, .nein => .zurueckweisen
    | .ja, .ja =>
      match allesGetroffen with
      | .ja => .abweisen
      | .nein => .weiter
      | .offen => .offen
    | _, _ => .offen

/-- Zwei Wochen ab einem Auslöser (§ 43 Abs 4 Z 2), Ende an freien Tagen nach § 33 Abs 2 AVG, Frühjahr 2020 als `offen`. -/
def zweiWochen (ausloeser erklaerung : Datum) : Wertung :=
  if Datum.lt erklaerung ausloeser then .offen else
  let ende := Datum.plusTage ausloeser 14
  AustrianLawLean.Grundlagen.GrundverkehrFrist.offenBis
    (Wertung.ofBool (Datum.le erklaerung (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 ende)))
    (AustrianLawLean.Grundlagen.GrundverkehrFrist.beruehrt2020 ausloeser ende)
    (AustrianLawLean.Grundlagen.Fristende.endeAvgOderArt5 (AustrianLawLean.Grundlagen.GrundverkehrFrist.spaeter
      (AustrianLawLean.Grundlagen.GrundverkehrFrist.verlaengertAntrag ausloeser ende) ⟨2020, 5, 15⟩))
    erklaerung

/-- § 43 Abs 4 Z 2: Ist die schriftliche Erklärung, Partei sein zu wollen, rechtzeitig? Auslöser vor dem 1. Juli 2010 oder keiner
    angegeben: `offen`.
    @key 20000403/p43/abs4 -/
def erklaerungRechtzeitig (veroeffentlichung verstaendigung : Option Datum) (erklaerung : Datum) : Wertung :=
  let eins (d : Datum) : Wertung := if Datum.lt d inkrafttreten then .offen else zweiWochen d erklaerung
  match veroeffentlichung, verstaendigung with
  | some a, some b => if eins a = eins b then eins a else .offen
  | some a, none => eins a
  | none, some b => eins b
  | none, none => .offen

/-! ## Sätze -/

/-- Lit b hat nach der Begriffsbestimmung des § 36 Z 2 keinen Fall, nach dem Modell schon. -/
theorem tatbestand35_woertlich :
    tatbestand35 .natur ⟨.nein, .nein, .ja, .ja⟩ = .ja ∧ tatbestand35Woertlich .natur ⟨.nein, .nein, .ja, .ja⟩ = .nein ∧
      tatbestand35 .natur ⟨.nein, .nein, .nein, .ja⟩ = .nein := by decide

/-- Beim Boden hilft Verschulden nicht über die Z 11 bis 13 hinweg. -/
theorem boden_ohne_verschulden (a b v v' : Wertung) (t : Wertung) :
    tatbestand35 .boden ⟨a, t, b, v⟩ = tatbestand35 .boden ⟨a, t, b, v'⟩ := rfl

/-- Die Bewilligung nach Z 7 wirkt nur bei Lebensräumen und Arten. -/
theorem bewilligung_nur_natur (a : Ausschluesse) :
    ausschluss .boden a = ausschluss .boden { a with bewilligt := .ja } ∧ ausschluss .natur { a with bewilligt := .ja } = .ja := by
  refine ⟨rfl, ?_⟩
  simp only [ausschluss]
  cases a.diffus <;> cases a.konflikt <;> cases a.naturereignis <;> cases a.verteidigung <;>
    cases a.katastrophenschutz <;> cases a.atomhaftung <;> rfl

/-- Ein feststehender Ausschluss geht vor jeder offenen Wertung zum Tatbestand. -/
theorem sbg_uuig_ausschluss_vor_offen (s : Schutzgut) (t : Taetigkeit) (a : Ausschluesse) (h : ausschluss s a = .ja) :
    sachlich s t a = .ausgeschlossen := by
  simp [sachlich, h]

/-- Sind die Aufträge durch eigene Emissionen veranlasst, befreit Z 2 nicht. -/
theorem eigene_verursachung_sperrt (b v : Wertung) :
    kostenfrei ⟨v, .nein, .nein, b, .ja⟩ = .nein := by
  cases b <;> cases v <;> rfl

/-- Steht fest, dass der Eigentümer nicht zugestimmt hat, sind die zwei Lesarten gleich. -/
theorem lesarten_ohne_zustimmung (g u : Wertung) :
    eigentuemerLesartA .nein g u = eigentuemerLesartB .nein g u := by
  cases g <;> cases u <;> rfl

/-! ## Beispiele -/

/-- Muster ohne Ausschluss. -/
def musterOhneAusschluss : Ausschluesse := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

example : abschnitt4 .natur ⟨.ja, .nein, .ja, .nein⟩ musterOhneAusschluss ⟨⟨2015, 3, 1⟩, none, .nein, ⟨2026, 12, 31⟩⟩ = .anzuwenden := by
  decide +kernel
example : abschnitt4 .boden ⟨.ja, .nein, .ja, .ja⟩ musterOhneAusschluss ⟨⟨2015, 3, 1⟩, none, .nein, ⟨2026, 12, 31⟩⟩ = .nichtErfasst := by
  decide +kernel
example : abschnitt4 .natur ⟨.ja, .nein, .ja, .nein⟩ musterOhneAusschluss ⟨⟨2010, 6, 30⟩, none, .nein, ⟨2026, 12, 31⟩⟩ = .vorInkraft := by
  decide +kernel
example : abschnitt4 .natur ⟨.ja, .nein, .ja, .nein⟩ musterOhneAusschluss ⟨⟨2010, 7, 1⟩, none, .nein, ⟨2026, 12, 31⟩⟩ = .anzuwenden := by
  decide +kernel
example : abschnitt4 .natur ⟨.ja, .nein, .ja, .nein⟩ musterOhneAusschluss ⟨⟨2015, 3, 1⟩, some ⟨2010, 1, 1⟩, .ja, ⟨2026, 12, 31⟩⟩ =
    .taetigkeitVorherBeendet := by decide +kernel
example : abschnitt4 .natur ⟨.ja, .nein, .ja, .nein⟩ musterOhneAusschluss ⟨⟨2015, 3, 1⟩, none, .nein, ⟨2045, 3, 2⟩⟩ =
    .aelterAls30Jahre := by decide +kernel
example : abschnitt4 .natur ⟨.ja, .nein, .ja, .nein⟩ musterOhneAusschluss ⟨⟨2015, 3, 1⟩, none, .nein, ⟨2045, 3, 1⟩⟩ =
    .anzuwenden := by decide +kernel
example : abschnitt4 .natur ⟨.offen, .nein, .ja, .nein⟩ musterOhneAusschluss ⟨⟨2015, 3, 1⟩, none, .nein, ⟨2026, 12, 31⟩⟩ = .offen := by
  decide +kernel
example : sachlich .natur ⟨.ja, .nein, .ja, .nein⟩ { musterOhneAusschluss with naturereignis := .ja } = .ausgeschlossen := by decide +kernel
example : informationspflicht true .nein = .ja ∧ informationspflicht false .nein = .nein := by decide +kernel
example : absehenDarf .nein .ja = .ja ∧ absehenDarf .nein .nein = .nein := by decide +kernel
/- Kenntnis 16. März 2024: die drei Monate enden am Sonntag, 16. Juni 2024, also am 17. Juni. -/
example : ersatzRechtzeitig ⟨2024, 3, 16⟩ ⟨2024, 6, 17⟩ = .ja ∧ ersatzRechtzeitig ⟨2024, 3, 16⟩ ⟨2024, 6, 18⟩ = .nein := by
  decide +kernel
example : ersatzRechtzeitig ⟨2009, 3, 16⟩ ⟨2009, 4, 1⟩ = .offen := by decide +kernel
/- Kenntnis 10. Februar 2020: das Frühjahr 2020 kann die Frist verlängert haben. -/
example : ersatzRechtzeitig ⟨2020, 2, 10⟩ ⟨2020, 6, 1⟩ = .offen := by decide +kernel
example : kostenfrei ⟨.ja, .ja, .nein, .nein, .nein⟩ = .ja ∧ kostenfrei ⟨.nein, .ja, .nein, .nein, .nein⟩ = .nein ∧
    kostenfrei ⟨.nein, .nein, .nein, .ja, .nein⟩ = .ja ∧ kostenfrei ⟨.offen, .ja, .nein, .nein, .nein⟩ = .offen := by decide +kernel
example : eigentuemerHaftet .ja .ja .nein .nein = .offen ∧ eigentuemerHaftet .ja .nein .ja .ja = .ja ∧
    eigentuemerHaftet .ja .nein .ja .nein = .nein ∧ eigentuemerHaftet .nein .ja .ja .ja = .nein := by decide +kernel
example : nachfolgerHaftet .ja .nein .ja = .ja ∧ nachfolgerHaftet .ja .nein .nein = .nein := by decide +kernel
example : umweltbeschwerde ⟨2026, 12, 31⟩ .ja (.person .nein .ja .ja .nein .nein) .nein = .zurueckweisen := by decide +kernel
example : umweltbeschwerde ⟨2026, 12, 31⟩ .ja (.person .ja .nein .nein .nein .nein) .ja = .abweisen := by decide +kernel
example : umweltbeschwerde ⟨2026, 12, 31⟩ .ja .umweltanwaltschaft .nein = .weiter := by decide +kernel
example : umweltbeschwerde ⟨2026, 12, 31⟩ .nein .umweltanwaltschaft .nein = .zurueckweisen := by decide +kernel
example : umweltbeschwerde ⟨2026, 12, 31⟩ .offen (.organisation .ja) .nein = .offen := by decide +kernel
example : umweltbeschwerde ⟨2021, 4, 6⟩ .ja (.naturschutzbeauftragte .ja) .nein = .offen := by decide +kernel
/- Veröffentlichung am 1. März 2024: zwei Wochen enden am 15. März 2024. -/
example : erklaerungRechtzeitig (some ⟨2024, 3, 1⟩) none ⟨2024, 3, 15⟩ = .ja ∧
    erklaerungRechtzeitig (some ⟨2024, 3, 1⟩) none ⟨2024, 3, 16⟩ = .nein := by decide +kernel
example : erklaerungRechtzeitig (some ⟨2024, 3, 1⟩) (some ⟨2024, 3, 8⟩) ⟨2024, 3, 20⟩ = .offen := by decide +kernel
example : erklaerungRechtzeitig (some ⟨2010, 6, 30⟩) none ⟨2010, 7, 1⟩ = .offen := by decide +kernel
example : erklaerungRechtzeitig none none ⟨2024, 3, 20⟩ = .offen := by decide +kernel

/-! ## Anordnung der Maßnahmen -/

/-- §§ 37 Abs 3, 38 Abs 3 und 4: wie die Behörde vorgeht. -/
inductive Massnahme where
  | keine
  | vorschreiben
  | unmittelbarAnordnen
  | offen
  deriving DecidableEq, Repr

/-- §§ 37 Abs 3 und 38 Abs 3 und 4: Liegt der Anlass vor (`versaeumt`: nach §§ 37 Abs 3, 38 Abs 3 nicht, nicht ausreichend oder nicht
    rechtzeitig getroffen; nach § 38 Abs 4 sind die angezeigten Sanierungsmaßnahmen nicht ausreichend oder nicht geeignet), ist
    vorzuschreiben, bei Gefahr im Verzug unmittelbar anzuordnen. Die Z 1 und 2 sind als Alternativen gelesen.
    @key 20000403/p37/abs3
    @key 20000403/p38/abs3
    @key 20000403/p38/abs4 -/
def massnahme (versaeumt gefahrImVerzug : Wertung) : Massnahme :=
  match versaeumt, gefahrImVerzug with
  | .nein, _ => .keine
  | .ja, .ja => .unmittelbarAnordnen
  | .ja, .nein => .vorschreiben
  | _, _ => .offen

example : massnahme .nein .offen = .keine ∧ massnahme .ja .ja = .unmittelbarAnordnen ∧ massnahme .ja .nein = .vorschreiben ∧
    massnahme .offen .ja = .offen ∧ massnahme .ja .offen = .offen := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert 20000403/p37/abs1: die Vermeidungsmaßnahmen selbst (Z 1); modelliert ist die Information (Z 2).
@nicht-modelliert 20000403/p38/abs1: Eindämmung und Sanierung (Z 2 und 3); modelliert ist die Information (Z 1).
@nicht-modelliert 20000403/p35/abs3: Vorrang strengerer Vorschriften über Vermeidung und Sanierung; hängt an diesen.
@nicht-modelliert 20000403/p37/abs2: Auskunfts-, Zutritts- und Probenbefugnisse der Behörde.
@nicht-modelliert 20000403/p37/abs4: kein weiterer landesrechtlicher Bewilligungsvorbehalt für angeordnete Maßnahmen.
@nicht-modelliert 20000403/p37/abs5: Gleichstellung vorerst nach anderen Vorschriften ergriffener Maßnahmen.
@nicht-modelliert 20000403/p38/abs2: Befugnisse der Behörde beim eingetretenen Schaden.
@nicht-modelliert 20000403/p38/abs6: kein weiterer Bewilligungsvorbehalt.
@nicht-modelliert 20000403/p38/abs7: Reihenfolge der Sanierung mehrerer Schäden; Ermessen.
@nicht-modelliert 20000403/p38/abs8: Gleichstellung vorerst ergriffener Maßnahmen.
@nicht-modelliert 20000403/p39/abs1: Umfang der Duldung (soweit „unbedingt erforderlich“).
@nicht-modelliert 20000403/p39/abs2: Eingriffe in fremde Rechte nach Interessenabwägung und Anhörung.
@nicht-modelliert 20000403/p39/abs4: Beendigung des Eingriffs in angemessener Frist.
@nicht-modelliert 20000403/p41/abs4: Übergang der Kostenpflicht bei gesellschaftsrechtlicher Gesamtrechtsnachfolge.
@nicht-modelliert 20000403/p41/abs6: Zuständigkeit der Behörde für Ersatzansprüche.
@nicht-modelliert 20000403/p41/abs7: Rückgriff vor den ordentlichen Gerichten bleibt unberührt.
@nicht-modelliert 20000403/p41/abs8: Verordnungsermächtigung für Pauschalbeträge.
@nicht-modelliert 20000403/p42/abs3: Glaubhaftmachung und Weiterleitung der Beschwerde.
@nicht-modelliert 20000403/p42/abs4: Stellungnahme der Betreiber und weiteres Vorgehen.
@nicht-modelliert 20000403/p43/abs1: örtliche Zuständigkeit.
@nicht-modelliert 20000403/p43/abs2: Belehrung auf Verlangen.
@nicht-modelliert 20000403/p43/abs3: Veröffentlichung und Verständigungen der Behörde.
@nicht-modelliert 20000403/p43/abs5: Unterrichtung der Gemeinde über das Sanierungsziel.
@nicht-modelliert 20000403/p43/abs6: Beschwerde- und Revisionsrecht der Landesregierung in Kostensachen.
-/

end AustrianLawLean.SbgUIG.Umweltschaden

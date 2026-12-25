import AustrianLawLean.AStG.Verfahren

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Ablehnung einer Beschwerde, Kosten und Ende des Verfahrens

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
25. Dezember 2026, CC BY 4.0. Fassung: § 6 (`NOR40173787`), § 13 (`NOR40173794`), § 17 (`NOR40173798`), § 31 (`NOR40202323`).

**§ 6 AStG** (`NOR40173787`): Abs 5: „Die Verfahrensregeln können vorsehen, dass Verbraucher bei Einleitung eines Verfahrens einen
geringfügigen Beitrag zu den Verfahrenskosten zu leisten haben.“ Abs 6: „Gesetzlich oder durch Verfahrensregeln kann vorgesehen
werden, dass die Bearbeitung einer Beschwerde abgelehnt wird, wenn 1. die Beschwerde mutwillig oder schikanös ist, 2. die
Beschwerde von einer AS-Stelle oder einem Gericht behandelt wird oder bereits behandelt worden ist, 3. der Streitwert einen
festgelegten Schwellenwert unter- oder überschreitet, 4. der Verbraucher die Beschwerde nicht innerhalb einer in den
Verfahrensregeln festgesetzten Frist von zumindest einem Jahr ab dem Zeitpunkt, zu dem er die Beschwerde beim Unternehmer
vorgebracht hat, bei der AS-Stelle eingereicht hat, 5. die Behandlung der Streitigkeit den effektiven Betrieb der AS-Stelle
ernsthaft beeinträchtigen würde, 6. der Verbraucher in der Beschwerde nicht glaubhaft macht, dass er eine Einigung mit dem
Unternehmer versucht hat oder diesen Versuch binnen einer von der AS-Stelle gesetzten angemessenen Frist nicht nachweislich
nachholt. Ablehnungsgründe dürfen den Zugang der Verbraucher zu Verfahren nicht erheblich beeinträchtigen.“

**§ 13 AStG** (`NOR40173794`): „Die Teilnahme am Verfahren ist für die Parteien, sofern nicht gesetzlich oder in den jeweiligen
Verfahrensregeln im Einklang mit § 6 Abs. 5 etwas anderes vorgesehen ist, kostenlos.“

**§ 17 AStG** (`NOR40173798`): „(1) Das Verfahren ist zu schließen, wenn 1. der Verbraucher seinen Antrag zurückzieht oder erklärt,
das Verfahren nicht fortsetzen zu wollen, 2. der Unternehmer am Verfahren nicht teilnimmt oder erklärt, das Verfahren nicht
fortsetzen zu wollen, 3. die AS-Stelle für die einlangende Beschwerde nicht zuständig ist, 4. ein Ablehnungsgrund nach § 6 Abs. 6
vorliegt oder 5. eine Einigung erzielt wurde oder der Einigungsversuch erfolglos verlaufen ist. (2) Mit Mitteilung des
Ergebnisses gilt das Verfahren als beendet.“

## Geltungsbeginn

§ 31 Abs 1 AStG (`NOR40202323`): „Die §§ 5 bis 19, 21 bis 23 und 25 bis 30 sind erst mit 9. Jänner 2016 anzuwenden.“ Jede
Funktion nimmt den Tag, nach dem gefragt wird (`stichtag`), und liefert vor dem 9. Jänner 2016 `none`. Die §§ 6, 13 und 17 führt
das RIS in einer einzigen Fassung.

## Annahmen und Lesarten

* **Stichtag:** `stichtag` ist der Tag des beurteilten Vorgangs (Ablehnung, Bestellung, Vorschlag). Wie Verfahren zu behandeln sind,
  die vor dem 9. Jänner 2016 begonnen haben und danach fortlaufen, sagt § 31 Abs 1 nicht näher; das Modell beurteilt das nicht.
* **Vorgesehen sein (Abs 6, Einleitung):** Ein Grund trägt eine Ablehnung nur, wenn ihn ein Gesetz oder die Verfahrensregeln
  vorsehen („kann vorgesehen werden“). Die Feld-Funktion `vorgesehen` sagt das je Ziffer.
* **Zugang (Abs 6, letzter Satz; Lesart):** Beeinträchtigt ein vorgesehener Grund den Zugang erheblich, trägt er keine Ablehnung.
  Ob er das tut, ist eine Wertung je Grund (`beeintraechtigt`). Der Satz nennt keine Rechtsfolge; die Lesart folgt aus „dürfen … nicht“.
* **Z 3 (Lesart):** „unter- oder überschreitet“ ist streng: Ein Streitwert genau in Höhe eines Schwellenwerts liegt weder darunter
  noch darüber. Nicht festgelegte Schwellen (`none`) tragen nichts.
* **Z 6 (Lesart):** Der Wortlaut verbindet „nicht glaubhaft macht … oder … nicht nachweislich nachholt“ mit „oder“. Gelesen wird
  beides zusammen: Der Grund liegt nur vor, wenn der Versuch weder glaubhaft gemacht noch fristgerecht nachgeholt ist. Wörtlich
  genommen wäre auch abzulehnen, wer den Versuch glaubhaft gemacht, aber nichts ‚nachgeholt‘ hat (`z6_lesarten`).
* **Z 4, Fristende an freien Tagen:** Wie bei den Fristen in `AStG.Verfahren` ist zwischen rechnerischem und verschobenem Ende `offen`
  (`versaeumt_freier_tag`).
* **Z 6, Nachfrist:** Die angemessene Frist zum Nachholen ist eine Eingabe (`nachfristAbgelaufen`); solange sie nicht gesetzt,
  angemessen und abgelaufen ist, trägt Z 6 nichts.
* **Kosten (§ 13 mit § 6 Abs 5):** Abs 5 erlaubt den Verfahrensregeln nur einen geringfügigen Beitrag der Verbraucher bei Einleitung.
  Ein höherer Beitrag ist nicht „im Einklang“ und ändert nichts an der Kostenfreiheit. Ob Verfahrensregeln Unternehmer mit Kosten
  belasten dürfen, sagt Abs 5 nicht; das Modell gibt dafür `offen` (Wortlautfrage: „im Einklang mit § 6 Abs. 5“ lässt sich auch als
  Verbot lesen).
* **§ 17 Abs 1 Z 2 und § 12 Abs 7:** § 12 Abs 7 kann die Freiwilligkeit für Unternehmer ausschließen; § 17 Abs 1 Z 2 verlangt die
  Schließung trotzdem, wenn der Unternehmer nicht teilnimmt. Das Modell folgt § 17 nach dem Wortlaut und beurteilt die Pflicht zur
  Teilnahme nicht.

## Rechtsprechung

Keine. Abfragen am 25. Dezember 2026: `ris.py judikatur "AStG §6"`, `"AStG §12"`, `"AStG §16"` (Justiz, Rechtssätze) und
`"AStG §6"` in den Entscheidungstexten: kein Treffer. Unter der Abkürzung „AStG“ allein findet das RIS auch Entscheidungen zum
Atomhaftungsgesetz und zu Versicherungsbedingungen; sie betreffen dieses Gesetz nicht. Materialien nicht gelesen.

## Befunde

* **Ohne Vorsehen keine Ablehnung (`nichts_vorgesehen`):** Sehen weder Gesetz noch Verfahrensregeln einen Grund vor, darf die Stelle
  die Beschwerde nach § 6 Abs 6 nicht ablehnen, gleich wie mutwillig sie ist.
* **Ein Ablehnungsgrund verlangt die Schließung (`schliessung_bei_ablehnung`):** Steht ein Grund des § 6 Abs 6 fest, ist das Verfahren
  auch nach § 17 Abs 1 Z 4 zu schließen.
* **Genau an der Schwelle wird nicht abgelehnt (`streitwert_an_der_schwelle`).**
* **Ein Beitrag bleibt geringfügig oder gar keiner (`verbraucher_beitrag_nur_geringfuegig`):** Ein Verbraucher schuldet ohne
  gesetzliche Regel nur dann Kosten, wenn die Verfahrensregeln sie vorsehen, sie bei Einleitung zu leisten und sie geringfügig sind.

## Nicht modelliert

* § 6 Abs 1 bis 4 (Pflicht zu Verfahrensregeln, deren Ziele, die Regel für offengelegte Umstände, ein Veröffentlichungsverbot):
  Inhaltsvorgaben an die Stellen; die Offenlegung selbst steht in `AStG.Stellen`.
* Die Verständigung über die Ablehnung (§ 6 Abs 7): ihre Frist in `AStG.Verfahren.verstaendigungRechtzeitig`, die Angabe der Gründe nicht.
* Wann ein Antrag ‚zurückgezogen‘, die Stelle „nicht zuständig“ oder ein Einigungsversuch ‚erfolglos‘ ist: Tatsachen.

@nicht-modelliert 20009242/p6/abs1: Pflicht der Stellen, Verfahrensregeln festzulegen; keine Rechtsfolge im Einzelfall.
@nicht-modelliert 20009242/p6/abs2: Zielvorgabe für die Verfahrensregeln (fair, praktisch, objektiv), eine Wertung ohne Rechenregel.
@nicht-modelliert 20009242/p6/abs3: Inhaltsvorgabe für die Verfahrensregeln zu offengelegten Umständen.
@nicht-modelliert 20009242/p6/abs4: Befugnis zu einem Veröffentlichungsverbot in den Verfahrensregeln; Inhalt und Folgen bestimmen erst diese.
@nicht-modelliert 20009242/p6/abs7: Die Frist der Verständigung steht in `AStG.Verfahren.verstaendigungRechtzeitig`.
@nicht-modelliert 20009242/p31/abs2: betrifft das Inkrafttreten der Fassung des § 8 Abs 2 von 2018 (siehe `AStG.Verfahren`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 Abs 5 und 6, 13, 17, 31 AStG (Ablehnungsgründe, Kostenfreiheit, Ende des Verfahrens; keine Rechtsprechung im RIS) | `nichts_vorgesehen`, `schliessung_bei_ablehnung`, `streitwert_an_der_schwelle`, `verbraucher_beitrag_nur_geringfuegig`, `z6_lesarten`

namespace AustrianLawLean.AStG.Ablehnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AStG

/-! ## § 31 Abs 1: Anwendungsbeginn -/

/-- **§ 31 Abs 1 AStG:** Die §§ 5 bis 19, 21 bis 23 und 25 bis 30 sind ab dem 9. Jänner 2016 anzuwenden.

    @key 20009242/p31/abs1 -/
def anwendbarAm (stichtag : Datum) : Bool := Datum.le ⟨2016, 1, 9⟩ stichtag

/-- **Satz (Grenze):** Am 8. Jänner 2016 noch nicht, am 9. Jänner 2016 schon. -/
theorem astg_anwendbar_grenze :
    anwendbarAm ⟨2016, 1, 8⟩ = false ∧ anwendbarAm ⟨2016, 1, 9⟩ = true := by decide

/-! ## § 6 Abs 6: Ablehnungsgründe -/

/-- Die Ziffern des § 6 Abs 6. -/
inductive Grund where
  /-- Z 1: mutwillig oder schikanös. -/
  | mutwillig
  /-- Z 2: von einer AS-Stelle oder einem Gericht behandelt. -/
  | behandelt
  /-- Z 3: Streitwert unter oder über einem festgelegten Schwellenwert. -/
  | streitwert
  /-- Z 4: Einreichfrist versäumt. -/
  | frist
  /-- Z 5: effektiver Betrieb der Stelle ernsthaft beeinträchtigt. -/
  | betrieb
  /-- Z 6: kein Einigungsversuch. -/
  | ohneEinigungsversuch
  deriving DecidableEq, Repr

/-- Alle Ziffern. -/
def alleGruende : List Grund := [.mutwillig, .behandelt, .streitwert, .frist, .betrieb, .ohneEinigungsversuch]

/-- Die Lage einer Beschwerde, soweit § 6 Abs 6 an sie anknüpft. -/
structure Beschwerde where
  /-- Welche Ziffern ein Gesetz oder die Verfahrensregeln vorsehen (§ 6 Abs 6 Einleitung). -/
  vorgesehen : Grund → Bool
  /-- Ob der vorgesehene Grund den Zugang der Verbraucher erheblich beeinträchtigt (letzter Satz), je Ziffer. -/
  beeintraechtigt : Grund → Wertung
  /-- Z 1 (Wertung). -/
  mutwilligOderSchikanoes : Wertung
  /-- Z 2: Eine AS-Stelle oder ein Gericht behandelt die Beschwerde oder hat sie behandelt. -/
  behandeltOderBehandeltWorden : Bool
  /-- Streitwert in Cent. -/
  streitwertCent : Nat
  /-- Festgelegter unterer Schwellenwert in Cent (`none`: keiner). -/
  untergrenzeCent : Option Nat
  /-- Festgelegter oberer Schwellenwert in Cent (`none`: keiner). -/
  obergrenzeCent : Option Nat
  /-- Tag, an dem der Verbraucher die Beschwerde beim Unternehmer vorgebracht hat. -/
  vorgebracht : Datum
  /-- Tag des Einlangens bei der AS-Stelle. -/
  eingereicht : Datum
  /-- Einreichfrist der Verfahrensregeln in Monaten. -/
  fristMonate : Nat
  /-- Z 5 (Wertung). -/
  betriebErnsthaftBeeintraechtigt : Wertung
  /-- Z 6: Der Einigungsversuch ist in der Beschwerde glaubhaft gemacht. -/
  versuchGlaubhaft : Wertung
  /-- Z 6: Der Versuch wurde binnen der gesetzten angemessenen Frist nachweislich nachgeholt. -/
  versuchNachgeholt : Bool
  /-- Z 6: Die Stelle hat eine angemessene Frist zum Nachholen gesetzt, und sie ist abgelaufen. -/
  nachfristAbgelaufen : Wertung

/-- **§ 6 Abs 6 Z 3 AStG:** Der Streitwert liegt unter dem unteren oder über dem oberen festgelegten Schwellenwert.

    @key 20009242/p6/abs6/z3 -/
def ausserhalbSchwellen (wert : Nat) (unten oben : Option Nat) : Bool :=
  (match unten with | some u => decide (wert < u) | none => false) ||
    (match oben with | some o => decide (o < wert) | none => false)

/-- **§ 6 Abs 6 Z 6 AStG** (Lesart, siehe Kopf): weder glaubhaft gemacht noch binnen der gesetzten, angemessenen und abgelaufenen Frist
    nachgeholt. Solange keine solche Frist abgelaufen ist, liegt der Grund nicht vor. -/
def ohneVersuch (glaubhaft : Wertung) (nachgeholt : Bool) (nachfristAbgelaufen : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht glaubhaft) (Wertung.und (Wertung.ofBool (!nachgeholt)) nachfristAbgelaufen)

/-- **§ 6 Abs 6 Z 4 AStG:** Ist die zulässige (mindestens einjährige) Einreichfrist versäumt? Fällt das rechnerische Ende auf einen
    freien Tag, ist zwischen ihm und dem verschobenen Ende `offen` (wie in `AStG.Verfahren.fristende`). Eine kürzere Frist trägt nichts.
    Daten vor 2000 rechnet das Modell nicht (`offen`).

    @key 20009242/p6/abs6/z4 -/
def versaeumt (vorgebracht eingereicht : Datum) (monate : Nat) : Wertung :=
  if vorgebracht.jahr < 2000 || eingereicht.jahr < 2000 then .offen
  else if Verfahren.einreichfristZulaessig monate then
    Wertung.nicht ((Verfahren.fristende (Datum.plusMonate vorgebracht monate)).rechtzeitig eingereicht.toTag)
  else .nein

/-- Ende Samstag, 15. Jänner 2028: am Samstag nicht versäumt, am Montag offen, am Dienstag versäumt; unter zwölf Monaten nie. -/
theorem versaeumt_freier_tag :
    versaeumt ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ 12 = .nein ∧ versaeumt ⟨2027, 1, 15⟩ ⟨2028, 1, 17⟩ 12 = .offen ∧
    versaeumt ⟨2027, 1, 15⟩ ⟨2028, 1, 18⟩ 12 = .ja ∧ versaeumt ⟨2027, 1, 15⟩ ⟨2030, 1, 1⟩ 11 = .nein ∧ versaeumt ⟨1999, 1, 15⟩ ⟨2027, 1, 1⟩ 12 = .offen := by decide +kernel

/-- Ob der Tatbestand der Ziffer vorliegt.

    @key 20009242/p6/abs6/z1
    @key 20009242/p6/abs6/z2
    @key 20009242/p6/abs6/z5
    @key 20009242/p6/abs6/z6 -/
def tatbestand (b : Beschwerde) : Grund → Wertung
  | .mutwillig => b.mutwilligOderSchikanoes
  | .behandelt => Wertung.ofBool b.behandeltOderBehandeltWorden
  | .streitwert => Wertung.ofBool (ausserhalbSchwellen b.streitwertCent b.untergrenzeCent b.obergrenzeCent)
  | .frist => versaeumt b.vorgebracht b.eingereicht b.fristMonate
  | .betrieb => b.betriebErnsthaftBeeintraechtigt
  | .ohneEinigungsversuch => ohneVersuch b.versuchGlaubhaft b.versuchNachgeholt b.nachfristAbgelaufen

/-- **§ 6 Abs 6 AStG:** Trägt die Ziffer eine Ablehnung? Sie muss vorgesehen sein, ihr Tatbestand vorliegen und sie darf den Zugang
    nicht erheblich beeinträchtigen.

    @key 20009242/p6/abs6/satz1 -/
def traegt (b : Beschwerde) (g : Grund) : Wertung :=
  if b.vorgesehen g then Wertung.und (tatbestand b g) (Wertung.nicht (b.beeintraechtigt g)) else .nein

/-- Disjunktion über eine Liste von Wertungen. -/
def irgendeine : List Wertung → Wertung
  | [] => .nein
  | w :: ws => Wertung.oder w (irgendeine ws)

/-- **§ 6 Abs 6 AStG:** Darf die Stelle die Bearbeitung ablehnen? `none` vor dem 9. Jänner 2016 und für Beschwerden, die vor diesem
    Tag eingelangt sind (nicht beurteilt).

    @key 20009242/p6/abs6/s1 -/
def ablehnbar (stichtag : Datum) (b : Beschwerde) : Option Wertung :=
  if anwendbarAm stichtag && anwendbarAm b.eingereicht then some (irgendeine (alleGruende.map (traegt b))) else none

/-- **Satz (nichts vorgesehen):** Sieht niemand einen Grund vor, ist die Beschwerde nicht ablehnbar, gleich wie die Wertungen ausfallen. -/
theorem nichts_vorgesehen (d : Datum) (b : Beschwerde) (hd : anwendbarAm d = true) (he : anwendbarAm b.eingereicht = true) (h : ∀ g, b.vorgesehen g = false) :
    ablehnbar d b = some .nein := by
  simp [ablehnbar, hd, he, alleGruende, traegt, h, irgendeine, Wertung.oder]

/-- Ist eines der Glieder `ja`, ist die Disjunktion `ja`. -/
theorem irgendeine_ja {ws : List Wertung} (h : Wertung.ja ∈ ws) : irgendeine ws = .ja := by
  induction ws with
  | nil => simp at h
  | cons w ws ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst h; simp only [irgendeine]; rfl
    · simp only [irgendeine, ih h]; cases w <;> rfl

/-- **Satz (ein feststehender Grund genügt):** Trägt eine Ziffer feststehend, ist die Beschwerde ablehnbar, gleich wie die übrigen
    Wertungen ausfallen. -/
theorem ablehnung_ein_grund_genuegt (d : Datum) (b : Beschwerde) (g : Grund) (hd : anwendbarAm d = true)
    (he : anwendbarAm b.eingereicht = true) (h : traegt b g = .ja) :
    ablehnbar d b = some .ja := by
  have hm : Wertung.ja ∈ alleGruende.map (traegt b) := by
    refine List.mem_map.2 ⟨g, ?_, h⟩
    cases g <;> decide
  simp [ablehnbar, hd, he, irgendeine_ja hm]

/-- **Satz (Zugang):** Beeinträchtigt jeder vorgesehene Grund den Zugang erheblich, ist nichts ablehnbar. -/
theorem zugang_sperrt (d : Datum) (b : Beschwerde) (hd : anwendbarAm d = true)
    (he : anwendbarAm b.eingereicht = true) (h : ∀ g, b.beeintraechtigt g = .ja) :
    ablehnbar d b = some .nein := by
  have ht : ∀ g, traegt b g = .nein := by
    intro g
    unfold traegt
    split
    · rw [h g]; cases tatbestand b g <;> rfl
    · rfl
  simp [ablehnbar, hd, he, alleGruende, ht, irgendeine, Wertung.oder]

/-- **Satz (an der Schwelle):** Ein Streitwert genau in Höhe des unteren oder oberen Werts liegt nicht außerhalb, ein Cent darunter
    bzw. darüber schon. -/
theorem streitwert_an_der_schwelle :
    ausserhalbSchwellen 5000 (some 5000) (some 100000) = false ∧
    ausserhalbSchwellen 4999 (some 5000) (some 100000) = true ∧
    ausserhalbSchwellen 100000 (some 5000) (some 100000) = false ∧
    ausserhalbSchwellen 100001 (some 5000) (some 100000) = true ∧
    ausserhalbSchwellen 1 none none = false := by decide

/-- Die wörtliche Gegenlesart zu Z 6: Jede der beiden Unterlassungen genügt. -/
def ohneVersuchWoertlich (glaubhaft : Wertung) (nachgeholt : Bool) (nachfristAbgelaufen : Wertung) : Wertung :=
  Wertung.oder (Wertung.nicht glaubhaft) (Wertung.und (Wertung.ofBool (!nachgeholt)) nachfristAbgelaufen)

/-- **Satz (Z 6, zwei Lesarten):** Wer den Versuch glaubhaft gemacht hat, ohne etwas nachzuholen, fällt nach dem Modell nicht unter
    Z 6, nach der wörtlichen Gegenlesart schon. -/
theorem z6_lesarten : ohneVersuch .ja false .ja = .nein ∧ ohneVersuchWoertlich .ja false .ja = .ja := by decide

/-- Eine Beschwerde ohne vorgesehenen Grund. -/
def muster : Beschwerde where
  vorgesehen := fun _ => false
  beeintraechtigt := fun _ => .nein
  mutwilligOderSchikanoes := .nein
  behandeltOderBehandeltWorden := false
  streitwertCent := 20000
  untergrenzeCent := some 5000
  obergrenzeCent := some 500000
  vorgebracht := ⟨2027, 2, 1⟩
  eingereicht := ⟨2027, 3, 1⟩
  fristMonate := 12
  betriebErnsthaftBeeintraechtigt := .nein
  versuchGlaubhaft := .ja
  versuchNachgeholt := false
  nachfristAbgelaufen := .ja

/-- Alle Ziffern vorgesehen. -/
def alleVorgesehen (b : Beschwerde) : Beschwerde := { b with vorgesehen := fun _ => true }

/-- Die Ausgänge der Prüfung: `nein` (nichts trifft zu), `ja` je Ziffer, `offen` (Wertung offen), `none` vor 2016. -/
theorem ablehnbar_beispiele :
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen muster) = some .nein ∧
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen { muster with mutwilligOderSchikanoes := .ja }) = some .ja ∧
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen { muster with behandeltOderBehandeltWorden := true }) = some .ja ∧
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen { muster with streitwertCent := 4999 }) = some .ja ∧
    ablehnbar ⟨2028, 3, 1⟩ (alleVorgesehen { muster with eingereicht := ⟨2028, 2, 2⟩ }) = some .ja ∧
    ablehnbar ⟨2028, 3, 1⟩ (alleVorgesehen { muster with eingereicht := ⟨2028, 2, 1⟩ }) = some .nein ∧
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen { muster with betriebErnsthaftBeeintraechtigt := .offen }) = some .offen ∧
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen { muster with versuchGlaubhaft := .nein }) = some .ja ∧
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen { muster with versuchGlaubhaft := .nein, nachfristAbgelaufen := .nein }) = some .nein ∧
    ablehnbar ⟨2027, 3, 1⟩ (alleVorgesehen { muster with eingereicht := ⟨2015, 3, 1⟩ }) = none ∧
    ablehnbar ⟨2015, 3, 1⟩ (alleVorgesehen { muster with mutwilligOderSchikanoes := .ja }) = none := by decide +kernel

/-! ## § 13 und § 6 Abs 5: Kosten -/

/-- **§ 13 mit § 6 Abs 5 AStG:** Muss die Partei nach den Verfahrensregeln Kosten tragen? `ja` bei gesetzlicher Anordnung
    (`gesetzlich`); sonst Verbraucher nur, wenn die Regeln einen Beitrag vorsehen (`vorgesehen`), er „bei Einleitung eines Verfahrens“ zu leisten
    (`beiEinleitung`) und geringfügig ist; bei
    Unternehmern mit vorgesehenem Beitrag `offen` (siehe Kopf). `none` vor dem 9. Jänner 2016.

    @key 20009242/p13
    @key 20009242/p6/abs5 -/
def kostenpflichtig (stichtag : Datum) (p : Verfahren.Partei) (gesetzlich vorgesehen beiEinleitung : Bool)
    (geringfuegig : Wertung) : Option Wertung :=
  if anwendbarAm stichtag then
    some (if gesetzlich then .ja
      else if vorgesehen then
        match p with
        | .verbraucher => if beiEinleitung then geringfuegig else .nein
        | .unternehmer => .offen
      else .nein)
  else none

/-- **Satz (ohne Regel kostenlos):** Ohne gesetzliche Anordnung und ohne Regel der Stelle ist die Teilnahme für beide Parteien
    kostenlos. -/
theorem kostenlos_ohne_regel (d : Datum) (p : Verfahren.Partei) (e : Bool) (g : Wertung) (hd : anwendbarAm d = true) :
    kostenpflichtig d p false false e g = some .nein := by
  simp [kostenpflichtig, hd]

/-- **Satz (Verbraucherbeitrag nur geringfügig):** Ohne gesetzliche Anordnung schuldet der Verbraucher nur dann feststehend Kosten,
    wenn die Regeln sie vorsehen und sie geringfügig sind. -/
theorem verbraucher_beitrag_nur_geringfuegig (d : Datum) (v e : Bool) (g : Wertung)
    (h : kostenpflichtig d .verbraucher false v e g = some .ja) : v = true ∧ e = true ∧ g = .ja := by
  unfold kostenpflichtig at h
  split at h
  · cases v <;> cases e <;> simp_all
  · simp at h

example : kostenpflichtig ⟨2027, 1, 1⟩ .verbraucher false true true .ja = some .ja ∧
    kostenpflichtig ⟨2027, 1, 1⟩ .verbraucher false true true .nein = some .nein ∧
    kostenpflichtig ⟨2027, 1, 1⟩ .verbraucher false true false .ja = some .nein ∧
    kostenpflichtig ⟨2027, 1, 1⟩ .unternehmer false true true .ja = some .offen ∧
    kostenpflichtig ⟨2027, 1, 1⟩ .unternehmer true false false .nein = some .ja ∧
    kostenpflichtig ⟨2016, 1, 8⟩ .verbraucher false false false .nein = none := by decide

/-! ## § 17: Ende des Verfahrens -/

/-- Die Lage für § 17 Abs 1. -/
structure Verlauf where
  /-- Z 1: Der Verbraucher zieht den Antrag zurück oder erklärt, nicht fortsetzen zu wollen. -/
  verbraucherSteigtAus : Bool
  /-- Z 2: Der Unternehmer nimmt nicht teil oder erklärt, nicht fortsetzen zu wollen. -/
  unternehmerSteigtAus : Bool
  /-- Z 3: Die Stelle ist nicht zuständig. -/
  unzustaendig : Bool
  /-- Z 4: Ein Ablehnungsgrund nach § 6 Abs 6 liegt vor (Ergebnis von `ablehnbar`). -/
  ablehnungsgrund : Wertung
  /-- Z 5: Eine Einigung ist erzielt. -/
  einigung : Bool
  /-- Z 5: Der Einigungsversuch ist erfolglos verlaufen. -/
  erfolglos : Bool

/-- **§ 17 Abs 1 AStG:** Ist das Verfahren zu schließen? `none` vor dem 9. Jänner 2016.

    @key 20009242/p17/abs1 -/
def zuSchliessen (stichtag : Datum) (v : Verlauf) : Option Wertung :=
  if anwendbarAm stichtag then
    some (Wertung.oder
      (Wertung.ofBool (v.verbraucherSteigtAus || v.unternehmerSteigtAus || v.unzustaendig || v.einigung || v.erfolglos))
      v.ablehnungsgrund)
  else none

/-- **§ 17 Abs 2 AStG:** Mit der Mitteilung des Ergebnisses gilt das Verfahren als beendet: am Tag der Mitteilung und später `ja`. Ohne
    Mitteilung bis zum Stichtag `offen`: Abs 2 sagt nicht, dass nur die Mitteilung das Verfahren beendet (Schließung nach Abs 1).
    `none` vor dem 9. Jänner 2016, auch wenn die Mitteilung davor liegt (§ 31 Abs 1).

    @key 20009242/p17/abs2 -/
def beendet (stichtag : Datum) (mitteilung : Option Datum) : Option Wertung :=
  if anwendbarAm stichtag && mitteilung.all anwendbarAm then
    some (match mitteilung with | some m => if Datum.le m stichtag then .ja else .offen | none => .offen)
  else none

/-- **§ 17 Abs 1 Z 4 AStG:** `zuSchliessen`, wobei der Ablehnungsgrund aus der Beschwerde selbst ermittelt wird (`ablehnbar`). -/
def zuSchliessenNach (stichtag : Datum) (b : Beschwerde) (v : Verlauf) : Option Wertung :=
  (ablehnbar stichtag b).bind (fun w => zuSchliessen stichtag { v with ablehnungsgrund := w })

/-- **Satz (Ablehnungsgrund schließt):** Ist die Beschwerde nach § 6 Abs 6 feststehend ablehnbar, ist das Verfahren zu schließen,
    gleich wie es sonst verlaufen ist. -/
theorem schliessung_bei_ablehnung (d : Datum) (b : Beschwerde) (v : Verlauf) (hb : ablehnbar d b = some .ja) :
    zuSchliessenNach d b v = some .ja := by
  have hd : anwendbarAm d = true := by
    unfold ablehnbar at hb
    split at hb <;> simp_all
  unfold zuSchliessenNach zuSchliessen
  rw [hb]
  simp only [Option.bind_some, hd]
  cases v.verbraucherSteigtAus <;> cases v.unternehmerSteigtAus <;> cases v.unzustaendig <;> cases v.einigung <;>
    cases v.erfolglos <;> rfl

/-- Ein laufendes Verfahren ohne Schließungsgrund. -/
def laufend : Verlauf := ⟨false, false, false, .nein, false, false⟩

example : zuSchliessen ⟨2027, 1, 1⟩ laufend = some .nein ∧
    zuSchliessen ⟨2027, 1, 1⟩ { laufend with verbraucherSteigtAus := true } = some .ja ∧
    zuSchliessen ⟨2027, 1, 1⟩ { laufend with unternehmerSteigtAus := true } = some .ja ∧
    zuSchliessen ⟨2027, 1, 1⟩ { laufend with unzustaendig := true } = some .ja ∧
    zuSchliessen ⟨2027, 1, 1⟩ { laufend with einigung := true } = some .ja ∧
    zuSchliessen ⟨2027, 1, 1⟩ { laufend with erfolglos := true } = some .ja ∧
    zuSchliessen ⟨2027, 1, 1⟩ { laufend with ablehnungsgrund := .offen } = some .offen ∧
    beendet ⟨2027, 4, 6⟩ (some ⟨2027, 4, 6⟩) = some .ja ∧
    beendet ⟨2027, 4, 5⟩ (some ⟨2027, 4, 6⟩) = some .offen ∧
    beendet ⟨2027, 4, 6⟩ none = some .offen ∧ beendet ⟨2015, 4, 6⟩ none = none ∧
    beendet ⟨2027, 1, 1⟩ (some ⟨2015, 1, 1⟩) = none ∧ beendet ⟨2027, 1, 1⟩ (some ⟨2016, 1, 9⟩) = some .ja := by decide

end AustrianLawLean.AStG.Ablehnung

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Jagdgesetz 1986: Vorkehrungen gegen Wildschäden (§ 62 und § 82g Z 3)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Steiermärkisches Jagdgesetz 1986 (Gesetzesnummer 20000850):
§ 62 (`LST40032050`, ab 6. Februar 2024), § 82g (`LST40033389`, ab 29. November 2024). Frühere Fassung von § 62:
`LST40018217` (bis 5. Februar 2024): Verwahren von Grundstücken ohne Unterscheidung von Wald und Kultursicherung, ohne
Einzelschutz und ohne das Verbot verletzender Ausführung; verletztes Wild beim Schreckschuss ohne Ersatzanspruch des
Jagdberechtigten.

Zitate:
* **§ 62 Abs 1 Satz 1 und 2:** „Grundeigentümerinnen/Grundeigentümer und Grundbesitzerinnen/Grundbesitzer sind befugt, ihre
  Grundstücke, im Fall von Waldgrundstücken Wiederbewaldungsflächen ab Verjüngungseinleitung bis zur Kultursicherung, durch
  Einzäunungen mit Wildschutzzäunen gegen das Eindringen des Wildes zu verwahren. Mit dem Eintreten der Kultursicherung ist der
  Wildschutzzaun zu entfernen.“
* **§ 62 Abs 2 Satz 3:** „Ferner dürfen GrundeigentümerInnen und GrundbesitzerInnen oder von ihnen bestimmte Personen in
  Weingärten in der Zeit vom 1. September bis 15. November sowie in Beerenobstanlagen (Ribisel, Erdbeeren, Holunder usw.) in der
  Zeit vom 15. März bis 31. Juli Wild durch blinde Schreckschüsse vertreiben.“
* **§ 62 Abs 2 letzter Satz:** „Schalenwild, Feldhasen und Wildkaninchen, welche in Wildschutzeinzäunungen eingedrungen sind und
  nicht ausgetrieben werden können, dürfen auch in der Schonzeit und, wenn erforderlich, zusätzlich zum Abschussplan von dem/der
  Jagdausübungsberechtigten oder dessen/deren Beauftragen erlegt werden.“
* **§ 62 Abs 2a:** „Wild, das nach der Artenschutzverordnung geschützt ist, darf nur vertrieben werden, wenn nach den
  Bestimmungen des Steiermärkischen Naturschutzgesetzes Ausnahmen vom Artenschutz erteilt worden sind.“
* **§ 62 Abs 4:** „Die/Der Jagdausübungsberechtigte bleibt für den trotz solcher Vorkehrungen vom Wild zugefügten Schaden
  ersatzpflichtig, wenn nicht von ihr/ihm dargetan wird, dass der Zweck dieser Vorkehrungen durch ein Verschulden der/des
  Geschädigten vereitelt worden ist.“
* **§ 82g Z 3:** „bestehenden Wildschutzzäune auf Waldflächen, die keine Wiederbewaldungsflächen im Sinne des § 62 darstellen,
  dürfen für den Zeitraum ihrer technischen Lebensdauer bestehen bleiben“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 62 gilt in der modellierten Fassung ab 6. Februar 2024 (LGBl Nr 21/2024). § 82g Z 3 lässt Wildschutzzäune, die bei diesem
Inkrafttreten auf Waldflächen ohne Wiederbewaldung bestanden, für ihre technische Lebensdauer stehen. Vor dem 6. Februar 2024:
`none`. `altzaunDarfBleiben` und `arbeitZulaessig` geben bis zum 28. November 2024 `none`: Gelesen ist § 82g erst in der
Fassung ab 29. November 2024.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Stmk §62"`: Justiz 0 Treffer, Vwgh 2 Treffer), 28. Dezember 2026.
* VwGH Ra 2018/10/0023 vom 21. November 2019 (`ECLI:AT:VWGH:2019:RA2018100023.L02`), zur Fassung vor 2024: Dem Wortlaut des
  § 62 Abs 1 sei nicht zu entnehmen, dass ein Zaun keine zulässige Vorkehrung wäre; er muss das Eindringen des Wildes nicht zur
  Gänze verhindern können.
* VwGH Ra 2018/10/0023 (`ECLI:AT:VWGH:2019:RA2018100023.L01`): Ein linear verlaufender Zaun im Wald ist eine Sperreinrichtung
  im Sinn des Forstgesetzes. Die Befugnis nach dem Jagdgesetz sagt darum nichts über die forstrechtliche Zulässigkeit; sie ist
  hier nicht geprüft.

## Befunde

* **Wald nur auf Wiederbewaldungsflächen:** Seit dem 6. Februar 2024 gibt § 62 Abs 1 im Wald nur auf Wiederbewaldungsflächen
  zwischen Verjüngungseinleitung und Kultursicherung eine Zaunbefugnis (`wald_nur_wiederbewaldung`); alte Zäune anderswo dürfen
  nach § 82g Z 3 nur ihre technische Lebensdauer über stehen, ohne Wiedererrichtung.
* **Schutz eingezäunter Flächen auch in der Schonzeit:** Für Schalenwild, Feldhasen und Wildkaninchen in Wildschutzeinzäunungen,
  die nicht ausgetrieben werden können, ist der Abschuss auch in der Schonzeit zulässig, über den Abschussplan hinaus nur, wenn
  erforderlich; für anderes Wild sagt der Satz nichts.

## Nicht modelliert

* § 62 Abs 2 Satz 1 und 2: die Arten des Fernhaltens (modelliert sind Berechtigung, Zweck, Hundeverbot), die Satz 4 verlangte
  Schonung beim Vertreiben („tunlichst“), Abs 1 Satz 3 (Einzelschutz von
  Forstpflanzen und Bäumen: Befugnis ohne Voraussetzung), Abs 3 Satz 2 (Information der Betroffenen); ob eine Ausnahme vom
  Artenschutz erteilt ist, ist Eingabe.
* Ob eine Vorkehrung zum Fangen eingerichtet oder verletzend ausgeführt ist (Wertung, Eingabe), die forstrechtliche Zulässigkeit
  eines Zauns (ForstG § 35), Ansprüche nach dem ABGB.
* Ob der Zweck der Vorkehrungen durch ein Verschulden vereitelt wurde (Wertung; hier nur, ob dies dargetan ist).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62, 82g Steiermärkisches Jagdgesetz 1986 | `kultursicherung_beendet`, `jaegerzaun_enger`

namespace AustrianLawLean.StmkJagdG.Vorkehrungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 62 in der Fassung LGBl Nr 21/2024. -/
def beginn : Datum := ⟨2024, 2, 6⟩

/-! ## Wildschutzzäune (Abs 1) -/

/-- Die Fläche, die eingezäunt werden soll. -/
structure Flaeche where
  /-- Waldgrundstück. -/
  wald : Bool
  /-- Wiederbewaldungsfläche. -/
  wiederbewaldung : Bool
  /-- Die Verjüngung ist eingeleitet. -/
  verjuengungEingeleitet : Bool
  /-- Die Kultursicherung ist eingetreten. -/
  kulturGesichert : Bool
  deriving DecidableEq, Repr

/-- @key 20000850/p62/abs1/satz1-2 @nicht-modelliert 20000850/p62/abs1/satz3: Befugnis zum Einzelschutz ohne Voraussetzung.
    § 62 Abs 1 Satz 1 und 2: Darf der Grundeigentümer oder Grundbesitzer die Fläche am Tag `am` mit einem Wildschutzzaun
    verwahren (und muss er ihn nicht wegen Kultursicherung entfernen)? `none` vor dem 6. Februar 2024. -/
def zaunBefugnis (am : Datum) (f : Flaeche) : Option Bool :=
  if Datum.lt am beginn then none
  else some (!f.wald || (f.wiederbewaldung && f.verjuengungEingeleitet && !f.kulturGesichert))

/-- @key 20000850/p62/abs1/satz4 § 62 Abs 1 Satz 4: Die Vorkehrungen (Zaun oder Einzelschutz) dürfen weder zum Fangen des Wildes
    eingerichtet noch so ausgeführt sein, dass sich Wild verletzt oder verendet. -/
def vorkehrungZulaessig (am : Datum) (zumFangen verletzend : Bool) : Option Bool :=
  if Datum.lt am beginn then none else some (!zumFangen && !verletzend)

/-- @key 20000850/p82g/z3
    @nicht-modelliert 20000850/p82g/t1: Einleitungssatz der Ziffern.
    @nicht-modelliert 20000850/p82g/z1: Weitergeltung genehmigter Pachtverträge, keine Rechnung (im Kopf genannt).
    @nicht-modelliert 20000850/p82g/z2: Weitergeltung ausgestellter Jagdkarten; anderes Sachgebiet (`StmkJagdG.Jagdkarte`).
    § 82g Z 3: Ein Wildschutzzaun, der beim Inkrafttreten auf einer Waldfläche ohne
    Wiederbewaldung bestand. Er darf während seiner technischen Lebensdauer bestehen bleiben, solange er seine Schutzfunktion erfüllt;
    erfüllt er sie nicht mehr, ist er zu entfernen. `nein` nach Ablauf der Lebensdauer (**Umkehrschluss** aus ‚für den Zeitraum ihrer
    technischen Lebensdauer‘). `none` vor dem 29. November 2024 (gelesene Fassung). -/
def altzaunDarfBleiben (am : Datum) (inLebensdauer funktionErfuellt : Bool) : Option Bool :=
  if Datum.lt am ⟨2024, 11, 29⟩ then none else some (inLebensdauer && funktionErfuellt)

/-- Arten der Maßnahmen an einem bestehenden Altzaun (§ 82g Z 3). -/
inductive Arbeit where
  /-- Notwendige Instandhaltung oder Instandsetzung. -/
  | instandhaltung
  /-- Wiedererrichtung. -/
  | wiedererrichtung
  deriving DecidableEq, Repr

/-- § 82g Z 3 zweiter Halbsatz: nur notwendige Instandhaltung und Instandsetzung, keine Wiedererrichtung. `none` vor dem
    29. November 2024. -/
def arbeitZulaessig (am : Datum) (a : Arbeit) : Option Bool :=
  if Datum.lt am ⟨2024, 11, 29⟩ then none else some (decide (a = .instandhaltung))

/-! ## Vertreiben (Abs 2 und 2a) -/

/-- Kulturen, in denen mit blinden Schreckschüssen vertrieben werden darf (Abs 2 Satz 3). -/
inductive Kultur where
  /-- Weingärten. -/
  | weingarten
  /-- Beerenobstanlagen. -/
  | beerenobst
  /-- Andere Flächen. -/
  | andere
  deriving DecidableEq, Repr

/-- Zeitfenster: Monat und Tag als eine Zahl `100 * monat + tag`. -/
def imJahresfenster (am : Datum) (von bis_ : Nat) : Bool :=
  decide (von ≤ 100 * am.monat + am.tag) && decide (100 * am.monat + am.tag ≤ bis_)

/-- @key 20000850/p62/abs2/satz3 Gibt § 62 die Befugnis, hier mit blinden Schreckschüssen zu vertreiben? Nur
    Grundeigentümern, Grundbesitzern und von ihnen bestimmten Personen (`berechtigt`), nur in Weingärten und Beerenobstanlagen
    im jeweiligen Zeitraum, und geschütztes Wild nur mit Ausnahme (Abs 2a). `some false` heißt: § 62 gibt die Befugnis nicht
    (**Umkehrschluss** innerhalb des Satzes; die übrigen Mittel der Sätze 1 und 2 bleiben). `none` vor dem 6. Februar 2024. -/
def schreckschuss (am : Datum) (k : Kultur) (berechtigt geschuetzt ausnahmeErteilt : Bool) : Option Bool :=
  if Datum.lt am beginn then none
  else some <| berechtigt && (!geschuetzt || ausnahmeErteilt) && match k with
    | .weingarten => imJahresfenster am 901 1115
    | .beerenobst => imJahresfenster am 315 731
    | .andere => false

/-- @key 20000850/p62/abs2/satz1 @key 20000850/p62/abs2/satz2 @key 20000850/p62/abs2/satz6
    @nicht-modelliert 20000850/p62/abs2/satz4: Art der Ausführung („tunlichst“), Sorgfaltsmaßstab ohne genannte Rechtsfolge.
    Abs 2 Satz 1: Fernhalten von den eigenen Grundstücken (selbst oder durch bestimmte Personen: `berechtigt`) zur Vermeidung von
    Wildschäden (`zurSchadensvermeidung`) durch Klappern, Wildscheuchen, Nachtfeuer und dergleichen, jedoch ohne frei laufende
    Hunde; Abs 2a: artenschutzrechtlich geschütztes Wild nur mit Ausnahme. `some false` heißt: § 62 gibt die Befugnis nicht.
    `none` vor dem 6. Februar 2024. -/
def vertreiben (am : Datum) (berechtigt zurSchadensvermeidung freiLaufendeHunde geschuetzt ausnahmeErteilt : Bool) :
    Option Bool :=
  if Datum.lt am beginn then none
  else some (berechtigt && zurSchadensvermeidung && !freiLaufendeHunde && (!geschuetzt || ausnahmeErteilt))

/-- Wild, das in eine Wildschutzeinzäunung eingedrungen ist. -/
inductive Eindringling where
  /-- Schalenwild. -/
  | schalenwild
  /-- Feldhase. -/
  | feldhase
  /-- Wildkaninchen. -/
  | wildkaninchen
  /-- Anderes Wild. -/
  | anderes
  deriving DecidableEq, Repr

/-- @key 20000850/p62/abs2/satz5 Darf das eingedrungene Wild auch in der **Schonzeit** von der oder dem
    Jagdausübungsberechtigten erlegt werden? Wenn es nicht ausgetrieben werden kann. Für anderes Wild sagt der Satz nichts
    (`offen`). `none` vor dem 6. Februar 2024. -/
def erlegenImZaun (am : Datum) (w : Eindringling) (austreibbar : Bool) : Option Wertung :=
  if Datum.lt am beginn then none
  else some <| match w with
    | .anderes => .offen
    | _ => Wertung.ofBool (!austreibbar)

/-- @key 20000850/p62/abs2/satz5 Darf es auch **zusätzlich zum Abschussplan** erlegt werden? Zusätzlich zu den Voraussetzungen
    von `erlegenImZaun` nur, „wenn erforderlich“ (Wertung). `none` vor dem 6. Februar 2024. -/
def erlegenUeberAbschussplan (am : Datum) (w : Eindringling) (austreibbar : Bool) (erforderlich : Wertung) : Option Wertung :=
  if Datum.lt am beginn then none
  else some <| match w with
    | .anderes => .offen
    | _ => (Wertung.ofBool (!austreibbar)).und erforderlich

/-! ## Zäune der Jagdausübungsberechtigten (Abs 3) -/

/-- @key 20000850/p62/abs3/satz1 @key 20000850/p62/abs3/satz3 @nicht-modelliert 20000850/p62/abs3/satz2: Information der Betroffenen.
    Darf die oder der Jagdausübungsberechtigte ein fremdes Grundstück im Jagdgebiet einzäunen? Unter
    sinngemäßer Anwendung des Abs 1 (im Wald nur Wiederbewaldungsflächen) und soweit Eigentümer oder Besitzer in der Benützung
    nicht beeinträchtigt sind. `none` vor dem 6. Februar 2024. -/
def jaegerzaun (am : Datum) (f : Flaeche) (imJagdgebiet beeintraechtigtBenuetzung : Bool) : Option Bool :=
  (zaunBefugnis am f).map (fun b => b && imJagdgebiet && !beeintraechtigtBenuetzung)

/-! ## Ersatzpflicht trotz Vorkehrungen (Abs 4) -/

/-- @key 20000850/p62/abs4 Bleibt die oder der Jagdausübungsberechtigte trotz Vorkehrungen ersatzpflichtig? Nur wenn sie oder
    er **dartut**, dass der Zweck durch ein Verschulden der oder des Geschädigten vereitelt wurde, entfällt die Pflicht. `none` vor
    dem 6. Februar 2024. -/
def bleibtErsatzpflichtig (am : Datum) (verschuldenDargetan : Bool) : Option Bool :=
  if Datum.lt am beginn then none else some (!verschuldenDargetan)

/-! ## Sätze -/

/-- Im Wald gibt es außerhalb einer Wiederbewaldungsfläche zwischen Verjüngungseinleitung und Kultursicherung keine
    Zaunbefugnis (ausgewiesen: entfaltet die Definition). -/
theorem wald_nur_wiederbewaldung (am : Datum) (h : Datum.lt am beginn = false) (f : Flaeche) (hw : f.wald = true) :
    zaunBefugnis am f = some true ↔
      f.wiederbewaldung = true ∧ f.verjuengungEingeleitet = true ∧ f.kulturGesichert = false := by
  cases f with
  | mk wald wb ve kg =>
    simp only at hw
    subst hw
    cases wb <;> cases ve <;> cases kg <;> simp [zaunBefugnis, h]

/-- Mit dem Eintreten der Kultursicherung endet die Befugnis im Wald (der Zaun ist zu entfernen). -/
theorem kultursicherung_beendet (am : Datum) (h : Datum.lt am beginn = false) (f : Flaeche) (hw : f.wald = true)
    (hk : f.kulturGesichert = true) : zaunBefugnis am f = some false := by
  simp [zaunBefugnis, h, hw, hk]

/-- Ohne den Nachweis eines Verschuldens bleibt die Ersatzpflicht: Die Vorkehrungen allein befreien nicht (ausgewiesen:
    entfaltet die Definition). -/
theorem vereitelung_nur_bewiesen (am : Datum) (h : Datum.lt am beginn = false) :
    bleibtErsatzpflichtig am false = some true ∧ bleibtErsatzpflichtig am true = some false := by
  simp [bleibtErsatzpflichtig, h]

/-- Der Jägerzaun ist nie weiter erlaubt als der Zaun des Grundbesitzers. -/
theorem jaegerzaun_enger (am : Datum) (f : Flaeche) (i b : Bool) (h : jaegerzaun am f i b = some true) :
    zaunBefugnis am f = some true := by
  unfold jaegerzaun at h
  cases hz : zaunBefugnis am f with
  | none => simp [hz] at h
  | some v =>
    cases v
    · simp [hz] at h
    · rfl

/-! ## Beispiele -/

/-- Eine Wiederbewaldungsfläche, deren Verjüngung läuft. -/
def musterAufforstung : Flaeche :=
  { wald := true, wiederbewaldung := true, verjuengungEingeleitet := true, kulturGesichert := false }

example :
    zaunBefugnis ⟨2024, 2, 6⟩ musterAufforstung = some true ∧
    zaunBefugnis ⟨2024, 2, 5⟩ musterAufforstung = none ∧
    zaunBefugnis ⟨2026, 1, 1⟩ { musterAufforstung with kulturGesichert := true } = some false ∧
    zaunBefugnis ⟨2026, 1, 1⟩ { musterAufforstung with verjuengungEingeleitet := false } = some false ∧
    zaunBefugnis ⟨2026, 1, 1⟩ { musterAufforstung with wiederbewaldung := false } = some false ∧
    zaunBefugnis ⟨2026, 1, 1⟩ ⟨false, false, false, false⟩ = some true := by decide

example : zaunBefugnis ⟨2026, 6, 1⟩ musterAufforstung = some true :=
  (wald_nur_wiederbewaldung _ (by decide) _ rfl).2 ⟨rfl, rfl, rfl⟩

example : zaunBefugnis ⟨2026, 6, 1⟩ { musterAufforstung with kulturGesichert := true } = some false :=
  kultursicherung_beendet _ (by decide) _ rfl rfl

example : bleibtErsatzpflichtig ⟨2026, 6, 1⟩ false = some true := (vereitelung_nur_bewiesen _ (by decide)).1

example : jaegerzaun ⟨2026, 6, 1⟩ musterAufforstung true false = some true ∧
    jaegerzaun ⟨2026, 6, 1⟩ musterAufforstung true true = some false ∧
    jaegerzaun ⟨2026, 6, 1⟩ musterAufforstung false false = some false := by decide

example : zaunBefugnis ⟨2026, 6, 1⟩ musterAufforstung = some true :=
  jaegerzaun_enger _ _ true false (by decide)

example :
    vorkehrungZulaessig ⟨2026, 1, 1⟩ false false = some true ∧ vorkehrungZulaessig ⟨2026, 1, 1⟩ true false = some false ∧
    vorkehrungZulaessig ⟨2026, 1, 1⟩ false true = some false ∧ vorkehrungZulaessig ⟨2024, 1, 1⟩ false false = none ∧
    altzaunDarfBleiben ⟨2024, 11, 29⟩ true true = some true ∧ altzaunDarfBleiben ⟨2026, 1, 1⟩ false true = some false ∧
    altzaunDarfBleiben ⟨2026, 1, 1⟩ true false = some false ∧ altzaunDarfBleiben ⟨2024, 11, 28⟩ true true = none ∧
    arbeitZulaessig ⟨2026, 1, 1⟩ .instandhaltung = some true ∧ arbeitZulaessig ⟨2026, 1, 1⟩ .wiedererrichtung = some false := by
  decide

/-- Die Grenztage der beiden Fenster. -/
example :
    schreckschuss ⟨2026, 9, 1⟩ .weingarten true false false = some true ∧
    schreckschuss ⟨2026, 8, 31⟩ .weingarten true false false = some false ∧
    schreckschuss ⟨2026, 11, 15⟩ .weingarten true false false = some true ∧
    schreckschuss ⟨2026, 11, 16⟩ .weingarten true false false = some false ∧
    schreckschuss ⟨2026, 3, 15⟩ .beerenobst true false false = some true ∧
    schreckschuss ⟨2026, 3, 14⟩ .beerenobst true false false = some false ∧
    schreckschuss ⟨2026, 7, 31⟩ .beerenobst true false false = some true ∧
    schreckschuss ⟨2026, 8, 1⟩ .beerenobst true false false = some false ∧
    schreckschuss ⟨2026, 10, 1⟩ .andere true false false = some false ∧
    schreckschuss ⟨2026, 10, 1⟩ .weingarten false false false = some false ∧
    schreckschuss ⟨2026, 10, 1⟩ .weingarten true true false = some false ∧
    schreckschuss ⟨2026, 10, 1⟩ .weingarten true true true = some true ∧
    schreckschuss ⟨2023, 10, 1⟩ .weingarten true false false = none := by decide

example : erlegenUeberAbschussplan ⟨2026, 4, 1⟩ .schalenwild false .ja = some .ja ∧
    erlegenUeberAbschussplan ⟨2026, 4, 1⟩ .schalenwild false .nein = some .nein ∧
    erlegenUeberAbschussplan ⟨2026, 4, 1⟩ .feldhase false .offen = some .offen ∧
    erlegenUeberAbschussplan ⟨2026, 4, 1⟩ .wildkaninchen true .ja = some .nein ∧
    erlegenUeberAbschussplan ⟨2026, 4, 1⟩ .anderes false .ja = some .offen ∧
    erlegenUeberAbschussplan ⟨2023, 4, 1⟩ .schalenwild false .ja = none := by decide

example :
    vertreiben ⟨2026, 1, 1⟩ true true false false false = some true ∧
    vertreiben ⟨2026, 1, 1⟩ false true false false false = some false ∧
    vertreiben ⟨2026, 1, 1⟩ true false false false false = some false ∧
    vertreiben ⟨2026, 1, 1⟩ true true true false false = some false ∧
    vertreiben ⟨2026, 1, 1⟩ true true false true false = some false ∧
    vertreiben ⟨2026, 1, 1⟩ true true false true true = some true ∧
    erlegenImZaun ⟨2026, 4, 1⟩ .schalenwild false = some .ja ∧ erlegenImZaun ⟨2026, 4, 1⟩ .feldhase true = some .nein ∧
    erlegenImZaun ⟨2026, 4, 1⟩ .wildkaninchen false = some .ja ∧ erlegenImZaun ⟨2026, 4, 1⟩ .anderes false = some .offen ∧
    erlegenImZaun ⟨2023, 4, 1⟩ .schalenwild false = none := by decide

end AustrianLawLean.StmkJagdG.Vorkehrungen

import AustrianLawLean.Grundlagen.Wertung

/-!
# Bausparkassengesetz: Bausparvertrag und Verwendungszwecke (§ 1 BSpG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993, Gesetzesnummer
10004829). § 1 BSpG (`NOR40137551`, in Kraft seit 1. April 2012, Fassung ab 1. April 2012).

Zitate:
* **§ 1 Abs 1 BSpG (Sätze 1 und 2; Satz 3 über sonstige Tätigkeiten ist nicht zitiert):** „Bausparkassen sind Kreditinstitute, die auf Grund einer Konzession nach dem Bankwesengesetz
  (BWG) berechtigt sind, Einlagen von Bausparern (Bauspareinlagen) entgegenzunehmen und aus den angesammelten
  Beträgen den Bausparern für wohnungswirtschaftliche Maßnahmen und für Maßnahmen der Bildung und Pflege
  Gelddarlehen (Bauspardarlehen) zu gewähren (Bauspargeschäft). Das Bauspargeschäft darf nur von Bausparkassen
  betrieben werden.“
* **§ 1 Abs 2 BSpG:** „Bausparer ist, wer mit einer Bausparkasse einen Vertrag schließt, durch den er nach Leistung
  von Bauspareinlagen einen Rechtsanspruch auf Gewährung eines Bauspardarlehens erwirbt (Bausparvertrag).
  Zuteilung ist die Bereitstellung der Vertragssumme (Bausparguthaben und Bauspardarlehen) durch die Bausparkasse.“
* **§ 1 Abs 3 BSpG:** „Wohnungswirtschaftliche Maßnahmen im Sinne dieses Gesetzes sind: 1. die Errichtung,
  Beschaffung, Erhaltung und Verbesserung von überwiegend zu Wohnzwecken bestimmten Gebäuden und Wohnungen. Darunter
  sind zu verstehen: Eigenheime, Eigentumswohnungen, Miet- und Genossenschaftswohnungen, Dienstwohnungen, Wohnungen
  in Alten-, Pflege-, Studenten-, Schwestern- und Lehrlingsheimen sowie der Erwerb von Rechten zur dauernden
  Nutzung von Wohnraum, 2. die Errichtung, Beschaffung, Erhaltung und Verbesserung von anderen Gebäuden, soweit sie
  mittelbar Wohnzwecken dienen, 3. der Erwerb von Baugründen für die in Z 1 oder 2 genannten Zwecke, 4. die Ablöse
  von Verpflichtungen, die für unter Z 1 bis 3 genannte Zwecke eingegangen worden sind, 5. die Auszahlung
  weichender Erben, insoweit damit Erbansprüche auf Wohnhäuser, Eigenheime, Eigentumswohnungen oder auf einen für
  solche Bauten bestimmten Baugrund abgelöst werden, 6. Maßnahmen zur Erschließung und zur Förderung von
  Wohngebieten, 7. Gewerbliche Bauvorhaben, wenn sie in Zusammenhang mit dem Bau von Wohnungen oder in Gebieten
  durchgeführt werden, die dem Wohnen dienen, und wenn sie dazu bestimmt sind, zur Versorgung dieser Gebiete
  beizutragen.“
* **§ 1 Abs 4 BSpG:** „Maßnahmen der Bildung sind Ausgaben für die Berufsausbildung und die berufliche
  Weiterbildung sowie die damit in unmittelbarem Zusammenhang stehenden Nebenkosten.“
* **§ 1 Abs 5 BSpG:** „Maßnahmen der Pflege sind Ausgaben für die Betreuung und Hilfe sowie die medizinische
  Behandlung des pflegebedürftigen Bausparers oder eines pflegebedürftigen nahen Angehörigen des Bausparers, der
  Ersatz des durch die Pflege eines pflegebedürftigen nahen Angehörigen bedingten Verdienstentganges des Bausparers
  sowie die damit in unmittelbarem Zusammenhang stehenden Nebenkosten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BSpG"` und `"BSpG §7"` sowie `"Bausparkassengesetz"`, Gericht `Justiz`. Ein Treffer:
* **OGH RS0119033** (5 Ob 45/04k, 29. 3. 2004, ECLI:AT:OGH0002:2004:RS0119033, BSpG § 1 Abs 2), im Wortlaut: »Schließt
  der Erziehungsberechtigte im Namen des Minderjährigen einen Bausparvertrag ab und leistet er in der Folge aus
  seinem Vermögen Einzahlungen auf das Ansparkonto, so macht es für die Bausparkasse keinen Unterschied, ob der
  Erziehungsberechtigte bei seinen Einzahlungen im Namen des Minderjährigen oder als Drittzahler iSd § 1422 ABGB
  handelte. Ob dem Minderjährigen die auf das Bausparkonto gelangten Vermögenswerte vom Erziehungsberechtigten
  rechtswirksam zugewendet (geschenkt) wurden, betrifft allein das zwischen den beiden bestehende Innenverhältnis,
  beeinträchtigt also die Gläubigerstellung des Minderjährigen gegenüber der Bausparkasse (das Außenverhältnis)
  nicht.« Modell: `glaeubiger` (Anwendung auf eine vereinfachte Einzahlung, nur die Aussage über die
  Gläubigerstellung). Zu § 7 und § 10 BSpG fand die Abfrage keine Rechtssätze.

## Befunde

* **Wer Gläubiger ist, hängt nicht vom Innenverhältnis ab** (`glaeubiger_unabhaengig`): Nach RS0119033 bleibt der
  Minderjährige als Vertragspartner Gläubiger, ob die erziehungsberechtigte Person im Namen des Minderjährigen oder als Drittzahler einzahlt und ob die Zuwendung wirksam war (ausgewiesen: folgt aus der Definition `glaeubiger`; das Modell unterscheidet „im Namen des Minderjährigen“ und „als Drittzahler“ nicht). Das Modell
  gibt dem Satz die Form: Der Vertragspartner bleibt Gläubiger; Aussagen über die Zuwendung selbst (Schenkung,
  Genehmigung) macht es nicht.
* **Der Bezug entscheidet, wo die Ziffer ihn verlangt** (`erfasst_nein_bei_fehlendem_bezug`,
  `erfasst_offen_bei_offenem_bezug`): Bei den Verwendungen nach Z 1 bis 5 und Z 7 und bei der Pflege ist das Vorhaben
  nicht erfasst, wenn der Bezug feststehend fehlt, und offen, wenn er offen ist. Bei Verwendungen ohne Bezugsbedingung ist die
  Wertung gleichgültig (`sonstiges_nie_erfasst`, `erschliessung_stets_erfasst`, `bildung_stets_erfasst`; alle drei sind Auswertungen der Definition `erfasst`).
* **Erschließung braucht keine weitere Wertung** (`erschliessung_stets_erfasst`): Nach Z 6 genügt die Maßnahme selbst;
  das Modell lässt hier keine Wertung offen.
* **Monotonie** (`erfasst_monoton`): Entscheidet man den Bezug, ändert das Ergebnis nur ein offenes `offen` ab, nie ein
  entschiedenes.

## Nicht modelliert

* Ob das Vorhaben „überwiegend“ Wohnzwecken dient, „mittelbar“ Wohnzwecken dient oder zum Wohngebiet „beiträgt“, und
  wer ein „naher Angehöriger“ ist (das BSpG definiert den Begriff nicht): Diese Merkmale sind ein einziger Parameter
  `bezug` vom Typ `Wertung`, den der Aufrufer entscheidet.
* Welche `Verwendung` ein Vorhaben ist, entscheidet der Aufrufer. Auch dort stecken unbestimmte Begriffe, die das Modell nicht prüft: ob eine
  Ausgabe „Berufsausbildung“ oder „berufliche Weiterbildung“ ist (Abs 4: ein reiner Freizeitkurs wohl nicht), ob eine Maßnahme der „Erschließung“
  oder „Förderung von Wohngebieten“ dient (Z 6). Bei `bildung` und `erschliessung` liefert `erfasst` deshalb nur dann `ja`, wenn der
  Aufrufer die Verwendung richtig eingeordnet hat; das Modell lässt dort keine Wertung offen.
* Der Anspruch auf das Bauspardarlehen selbst (Zuteilung, Wartezeit) und die Allgemeinen Bedingungen (siehe `BSpG.Zinsen`
  für § 4).
* Welche Einzahlungen und Vermögenszuwendungen im Innenverhältnis wirksam sind (ABGB), und die Gläubigerstellung bei
  Zession, Verpfändung oder Tod.
* Die Verwendung der Darlehen im Ausland (§ 9 Abs 1 BSpG) und die Arten der Darlehen (§ 2 BSpG): siehe `BSpG.Geschaeft`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 BSpG, OGH RS0119033 | `erfasst_nein_bei_fehlendem_bezug`, `erfasst_monoton`, `glaeubiger_unabhaengig`

namespace AustrianLawLean.BSpG.Begriffe

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Art der Verwendung eines Bauspardarlehens, geordnet nach den Ziffern und Absätzen von § 1 Abs 3 bis 5 BSpG. -/
inductive Verwendung where
  /-- § 1 Abs 3 Z 1: Errichtung, Beschaffung, Erhaltung oder Verbesserung von überwiegend zu Wohnzwecken bestimmten
      Gebäuden und Wohnungen (einschließlich Erwerb von Rechten zur dauernden Nutzung von Wohnraum). -/
  | wohngebaeude
  /-- § 1 Abs 3 Z 2: Errichtung, Beschaffung, Erhaltung oder Verbesserung von anderen Gebäuden, soweit sie mittelbar
      Wohnzwecken dienen. -/
  | andereGebaeude
  /-- § 1 Abs 3 Z 3: Erwerb von Baugründen für die in Z 1 oder 2 genannten Zwecke. -/
  | baugrund
  /-- § 1 Abs 3 Z 4: Ablöse von Verpflichtungen, die für Zwecke nach Z 1 bis 3 eingegangen worden sind. -/
  | abloese
  /-- § 1 Abs 3 Z 5: Auszahlung weichender Erben, soweit damit Erbansprüche auf Wohnhäuser, Eigenheime,
      Eigentumswohnungen oder auf einen dafür bestimmten Baugrund abgelöst werden. -/
  | weichendeErben
  /-- § 1 Abs 3 Z 6: Maßnahmen zur Erschließung und zur Förderung von Wohngebieten. -/
  | erschliessung
  /-- § 1 Abs 3 Z 7: Gewerbliche Bauvorhaben im Zusammenhang mit dem Bau von Wohnungen oder in Wohngebieten, die zur
      Versorgung dieser Gebiete beitragen. -/
  | gewerblichesBauvorhaben
  /-- § 1 Abs 4: Ausgaben für die Berufsausbildung oder die berufliche Weiterbildung samt Nebenkosten. -/
  | bildung
  /-- § 1 Abs 5: Betreuung, Hilfe und medizinische Behandlung des pflegebedürftigen Bausparers oder eines
      pflegebedürftigen nahen Angehörigen, Verdienstentgang wegen der Pflege eines nahen Angehörigen, Nebenkosten. -/
  | pflege
  /-- Alles, was in § 1 Abs 3 bis 5 nicht genannt ist. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die drei Gruppen von Maßnahmen, für die ein Bauspardarlehen nach § 1 Abs 1 BSpG gewährt wird, und „nicht genannt“. -/
inductive Gruppe where
  /-- „Wohnungswirtschaftliche Maßnahmen“ (§ 1 Abs 3). -/
  | wohnungswirtschaftlich
  /-- „Maßnahmen der Bildung“ (§ 1 Abs 4). -/
  | bildung
  /-- „Maßnahmen der Pflege“ (§ 1 Abs 5). -/
  | pflege
  /-- Von § 1 Abs 3 bis 5 nicht genannt. Das ist kein Urteil über Zulässigkeit anderswo, sondern nur: das BSpG
      führt die Maßnahme nicht als Zweck des Bauspardarlehens auf. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Die Gruppe einer Verwendung nach § 1 Abs 3 bis 5 BSpG. -/
def gruppe : Verwendung → Gruppe
  | .wohngebaeude | .andereGebaeude | .baugrund | .abloese | .weichendeErben | .erschliessung
  | .gewerblichesBauvorhaben => .wohnungswirtschaftlich
  | .bildung => .bildung
  | .pflege => .pflege
  | .sonstiges => .nichtGenannt

/-- **Lesart:** Ob ein Vorhaben die zusätzliche Bedingung seiner Ziffer erfüllt, ist ein unbestimmter Rechtsbegriff. Der
    Parameter `bezug` fasst sie zusammen: Z 1 „überwiegend zu Wohnzwecken bestimmt“, Z 2 „mittelbar Wohnzwecken dienen“,
    Z 3 „für die in Z 1 oder 2 genannten Zwecke“, Z 4 „für unter Z 1 bis 3 genannte Zwecke“, Z 5 Erbansprüche auf Wohnhäuser, Eigenheime, Eigentumswohnungen
    oder einen dafür bestimmten Baugrund, Z 7 Zusammenhang mit Wohnungen oder Wohngebiet und Versorgung, Abs 5
    „pflegebedürftig“ (und bei Angehörigen „nah“). Für Z 6, Abs 4 und `sonstiges` wird er nicht gebraucht. Kein
    Vorgabewert: Wer die Wertung trifft, schreibt sie hin. -/
structure Vorhaben where
  /-- Die Verwendung des Darlehens. -/
  verwendung : Verwendung
  /-- Ob die zusätzliche Bedingung der Ziffer erfüllt ist (siehe die Strukturbeschreibung). -/
  bezug : Wertung

/-- **§ 1 Abs 3 bis 5 BSpG:** Gehört das Vorhaben zu den Maßnahmen, für die das Gesetz Bauspardarlehen vorsieht? `ja`: es
    ist genannt und die Bedingung der Ziffer erfüllt; `nein`: es ist nicht genannt oder die Bedingung fehlt feststehend;
    `offen`: die Bedingung ist nicht entschieden. Ausgangspunkt für die Prüfung ist der Wortlaut; ob die Bausparkasse im
    Einzelfall einen Darlehensantrag annimmt, ist nicht geregelt (Allgemeine Bedingungen). -/
def erfasst (v : Vorhaben) : Wertung :=
  match v.verwendung with
  | .sonstiges => .nein
  | .erschliessung => .ja
  | .bildung => .ja
  | _ => v.bezug

/-- Wer Gläubiger des Bausparguthabens ist: der Vertragspartner. -/
inductive Person where
  /-- Der Minderjährige, in dessen Namen der Vertrag geschlossen wurde. -/
  | minderjaehriger
  /-- Die erziehungsberechtigte Person. -/
  | erziehungsberechtigter
  deriving DecidableEq, Repr

/-- Eine Einzahlung auf ein Bausparkonto, vereinfacht: wer Vertragspartner ist, wer einzahlt, ob die Zuwendung an den
    Vertragspartner im Innenverhältnis wirksam war (`Wertung`, vom Aufrufer zu entscheiden). -/
structure Einzahlung where
  /-- Der Vertragspartner der Bausparkasse. -/
  vertragspartner : Person
  /-- Die Person, die aus ihrem Vermögen einzahlt. -/
  zahler : Person
  /-- Ob die Zuwendung im Innenverhältnis rechtswirksam war. -/
  zuwendungWirksam : Wertung

/-- **Anwendung von OGH RS0119033:** Die Gläubigerstellung gegenüber der Bausparkasse (Außenverhältnis) liegt beim
    Vertragspartner; das Innenverhältnis zwischen Zahler und Vertragspartner beeinträchtigt sie „nicht“. -/
def glaeubiger (e : Einzahlung) : Person := e.vertragspartner

/-- **Rechtsprechungssatz (OGH RS0119033, ECLI:AT:OGH0002:2004:RS0119033):** Für jede Einzahlung ändert weder die Person
    des Zahlers noch die Wirksamkeit der Zuwendung, wer Gläubiger gegenüber der Bausparkasse ist. Der Beweis ist `rfl`: Der
    Satz folgt aus der Definition `glaeubiger`, die dem Rechtssatz die Form gibt. Ob die erziehungsberechtigte Person „im
    Namen des Minderjährigen“ oder „als Drittzahler“ zahlt, unterscheidet das Modell nicht (kein Feld dafür). -/
theorem glaeubiger_unabhaengig (e : Einzahlung) (z : Person) (w : Wertung) :
    glaeubiger { e with zahler := z, zuwendungWirksam := w } = glaeubiger e := rfl

/-- Beispiel zu `glaeubiger_unabhaengig`: Die erziehungsberechtigte Person zahlt für den Minderjährigen ein, die
    Schenkung ist offen; Gläubiger bleibt der Minderjährige. -/
example : glaeubiger ⟨.minderjaehriger, .erziehungsberechtigter, .offen⟩ = .minderjaehriger := by decide

/-- Beispiel: Zahlt der Minderjährige selbst ein, ändert das nichts. -/
example : glaeubiger ⟨.minderjaehriger, .minderjaehriger, .ja⟩ = .minderjaehriger := by decide

/-- Beispiel: Ist die erziehungsberechtigte Person selbst Vertragspartner, ist sie Gläubiger (zweiter Ausgang von `glaeubiger`). -/
example : glaeubiger ⟨.erziehungsberechtigter, .minderjaehriger, .offen⟩ = .erziehungsberechtigter := by decide

/-! ## Sätze zu § 1 Abs 3 bis 5 -/

/-- Nach Z 6 genügt die Maßnahme selbst: kein Bezug ist zu bewerten, auch bei offenem Bezug ist das Ergebnis `ja`
    (Auswertung der Definition `erfasst`). -/
theorem erschliessung_stets_erfasst (b : Wertung) : erfasst ⟨.erschliessung, b⟩ = .ja := rfl

/-- Was § 1 Abs 3 bis 5 nicht nennt, ist nicht erfasst, gleichgültig wie der Bezug ausfällt (Auswertung der Definition
    `erfasst`). -/
theorem sonstiges_nie_erfasst (b : Wertung) : erfasst ⟨.sonstiges, b⟩ = .nein := rfl

/-- Nach Abs 4 genügt die Ausgabe für Berufsausbildung oder berufliche Weiterbildung selbst: Der Bezug ändert nichts
    (Auswertung der Definition `erfasst`). -/
theorem bildung_stets_erfasst (b : Wertung) : erfasst ⟨.bildung, b⟩ = .ja := rfl

/-- Beispiel zu `bildung_stets_erfasst`: auch bei verneintem Bezug ist die Weiterbildung erfasst. -/
example : erfasst ⟨.bildung, .nein⟩ = .ja := by decide

/-- Fehlt der Bezug feststehend, ist das Vorhaben bei den Verwendungen, die ihn brauchen (Z 1 bis 5 und Z 7, Pflege), nicht
    erfasst. -/
theorem erfasst_nein_bei_fehlendem_bezug (v : Verwendung) (h1 : v ≠ .sonstiges) (h2 : v ≠ .erschliessung)
    (h3 : v ≠ .bildung) : erfasst ⟨v, .nein⟩ = .nein := by
  cases v <;> simp_all [erfasst]

/-- Ist der Bezug offen, ist das Ergebnis bei denselben Verwendungen offen (nicht `nein`). -/
theorem erfasst_offen_bei_offenem_bezug (v : Verwendung) (h1 : v ≠ .sonstiges) (h2 : v ≠ .erschliessung)
    (h3 : v ≠ .bildung) : erfasst ⟨v, .offen⟩ = .offen := by
  cases v <;> simp_all [erfasst]

/-- **Monotonie:** Entscheidet man den Bezug, verfeinert sich das Ergebnis (nie wird aus `ja` ein `nein`). -/
theorem erfasst_monoton (v : Verwendung) (b b' : Wertung) (h : Wertung.Verfeinert b b') :
    Wertung.Verfeinert (erfasst ⟨v, b⟩) (erfasst ⟨v, b'⟩) := by
  cases v <;> simp [erfasst, h, Wertung.verfeinert_refl]

/-- `sonstiges` ist die einzige Verwendung ohne Gruppe. -/
theorem nicht_genannt_gdw (v : Verwendung) : gruppe v = .nichtGenannt ↔ v = .sonstiges := by
  cases v <;> simp [gruppe]

/-- Jede Gruppe wird erreicht. -/
example : gruppe .wohngebaeude = .wohnungswirtschaftlich ∧ gruppe .bildung = .bildung ∧ gruppe .pflege = .pflege ∧
    gruppe .sonstiges = .nichtGenannt := by decide

/-- Nicht-Leerheit: Ein Eigenheimbau mit entschiedenem Wohnbezug ist erfasst (`ja`), mit offenem Bezug offen, ohne Wohnbezug
    nicht erfasst. -/
example : erfasst ⟨.wohngebaeude, .ja⟩ = .ja ∧ erfasst ⟨.wohngebaeude, .offen⟩ = .offen ∧
    erfasst ⟨.wohngebaeude, .nein⟩ = .nein := by decide

/-- Nicht-Leerheit: Die berufliche Weiterbildung (Abs 4) ist erfasst, ein Urlaub (`sonstiges`) nicht. -/
example : erfasst ⟨.bildung, .offen⟩ = .ja ∧ erfasst ⟨.sonstiges, .ja⟩ = .nein := by decide

end AustrianLawLean.BSpG.Begriffe

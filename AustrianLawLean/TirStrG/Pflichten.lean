import AustrianLawLean.TirStrG.Anrainer
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Straßengesetz: Anliegerpflichten, Beiträge, Maut, Vorarbeiten (§§ 50 bis 58)

Fassung: RIS, Landesrecht Tirol, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000250. Geltende Dokumente: § 50
`LTI40019103`, § 51 `LTI40019104`, § 52 `LTI40019105`, § 56 `LTI40019109` (gültig ab 1. 4. 1989), § 53 `LTI40034946`, § 54 `LTI40034947`,
§ 58 `LTI40034949` (ab 1. 1. 2014), § 57 `LTI40050632`, § 57b `LTI40050639` (ab 26. 3. 2024).
Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000250):
* **§ 52 Abs 1:** „Wässer, Abwässer und sonstige Flüssigkeiten dürfen nicht auf Straßen abgeleitet werden.“
* **§ 53 Abs 3:** „Die Eigentümer von Grundstücken an Straßen haben gegenüber dem Straßenverwalter Anspruch auf Vergütung der ihnen durch Maßnahmen im Sinne des Abs. 1 lit. b verursachten Vermögensnachteile.“
* **§ 56 Abs 5:** „Beiträge nach Abs. 2 sind, wenn die besondere Benützung voraussichtlich nicht länger als ein Jahr dauern wird, spätestens nach ihrer Beendigung, wenn sie voraussichtlich länger als ein Jahr dauern wird, spätestens am Ende eines jeden Jahres der Benützung zu leisten.“
* **§ 57 Abs 6:** „Der Monatstarif darf nicht mehr als 10 v.H. des Jahrestarifs, der Wochentarif nicht mehr als 5 v.H. des Jahrestarifs und der Tagestarif nicht mehr als 2 v.H. des Jahrestarifs betragen.“
* **§ 57 Abs 7:** „Der Zweimonatstarif darf nicht mehr als 30 v.H. des Jahrestarifs, der Monatstarif nicht mehr als 19 v.H. des Jahrestarifs, der Zehn-Tages-Tarif nicht mehr als 12 v.H. des Jahrestarifs, der Wochentarif nicht mehr als 11 v.H. des Jahrestarifs und der Tagestarif nicht mehr als 9 v.H. des Jahrestarifs betragen.“
* **§ 57 Abs 10:** „Schuldner der Maut- oder Benutzungsgebühr ist der Lenker des Kraftfahrzeuges oder dessen Zulassungsbesitzer.“
* **§ 58 Abs 2:** „Die beabsichtigte Durchführung von Vorarbeiten ist mindestens zwei Wochen vorher durch öffentlichen Anschlag und in sonst ortsüblicher Weise in der Gemeinde bekanntzumachen.“

Das Gesetz gilt für öffentliche Straßen (§ 1 Abs 1 lit a); für private Straßen mit öffentlichem Verkehr nur der 13. und 15. Abschnitt, also
nicht die hier modellierten Bestimmungen.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026 (`LStG Tir`): § 52 0 Treffer, § 53 6, § 57 1, § 58 1. Die Treffer ergingen zum Tiroler
Straßengesetz 1951 (Bebauung, Trasse; andere §§-Zählung) und sind nicht auf die modellierten Bestimmungen übertragen. OGH, VfGH und
Entscheidungstexte nicht abgefragt.

## Geltungsbeginn

§§ 50 bis 52 und 56 gelten seit dem 1. 4. 1989; §§ 53, 54, 58 in dieser Fassung seit dem 1. 1. 2014 (früher zusätzlich eine
Berufung an den unabhängigen Verwaltungssenat). §§ 57 und 57b gelten in dieser Fassung seit dem 26. 3. 2024; die Vorfassung kannte nur ein
‚Benützungsentgelt‘ ohne die Tarifgrenzen. Funktionen mit Stichtag sagen davor `none`.

## Befunde

* **Bei Benutzungsgebühren für schwere Nutzfahrzeuge dürfen Monat, Woche und Tag höchstens 10, 5 und 2 v.H. des Jahrestarifs kosten; bei
  Pkw und leichten Fahrzeugen höchstens 30, 19, 12, 11 und 9 v.H. (`schwer_strenger`).**
* **Die Grenze gilt für jeden Zeitraum einzeln: Ein Tarif, der die Grenze einhält, hält sie auch nach jeder Senkung ein (`senkung_bleibt_zulaessig`).**
* **Von den Duldungen der §§ 53 und 54 werden nur die Gräben und Sickergruben und die Schutzanlagen vergütet, die freie Ableitung und der
  Schnee nicht (`graeben_und_schutzanlagen_verguetet`); Vorarbeiten haben mit § 58 Abs 4 einen eigenen Anspruch.**

## Nicht modelliert

* @nicht-modelliert 20000250/p56/abs5/satz1-2: Fälligkeit der Baubeiträge und Vorauszahlung auf Verlangen
* @nicht-modelliert 20000250/p57/abs8/satz2-3: Aufwendungen bei Übertragung und Höchstsätze der Richtlinie 1999/62/EG (Anhang nicht modelliert)
* @nicht-modelliert 20000250/p53/abs2: Schonungsgebot mit wirtschaftlich vertretbarem Aufwand, ohne bestimmte Rechtsfolge
* @nicht-modelliert 20000250/p53/abs4: Festsetzung der Vergütung durch die Behörde unter Verweis auf § 65
* @nicht-modelliert 20000250/p56/abs3: Zuständigkeit zur Festsetzung mangels Vertrag, Verfahren
* @nicht-modelliert 20000250/p56/abs4: Auskunftspflicht ohne eigene Rechtsfolge zum Rechnen
* @nicht-modelliert 20000250/p56/abs6: Eintreibung im Verwaltungsweg
* @nicht-modelliert 20000250/p57/abs2: Verbot der Diskriminierung des internationalen Verkehrs und der Wettbewerbsverzerrung, unionsrechtliche Wertung
* @nicht-modelliert 20000250/p57/abs5: Verhältnis zur Dauer ohne Maßstab außer den Grenzen der Abs 6 und 7
* @nicht-modelliert 20000250/p57/abs6/satz1: Aufzählung der Zeiträume, die für schwere Nutzfahrzeuge mindestens anzubieten sind
* @nicht-modelliert 20000250/p57/abs7/satz1: Aufzählung der Zeiträume, die für Pkw und leichte Fahrzeuge mindestens anzubieten sind
* @nicht-modelliert 20000250/p57/abs10/satz1-2: Entstehen und Fälligkeit mit dem Beginn der Benutzung, ohne weitere Bedingung
* @nicht-modelliert 20000250/p57/abs10/satz5: Hinweis auf die spätere Einhebung, ohne genannte Rechtsfolge
* @nicht-modelliert 20000250/p57b/abs1: Genehmigungsvorbehalt, die Voraussetzungen stehen in Abs 2 und 3
* @nicht-modelliert 20000250/p57b/abs4: Bekanntmachung durch den Straßenverwalter ohne Frist und Form
* @nicht-modelliert 20000250/p58/abs3: Duldungspflicht und Entscheidung der Behörde über einzelne Vorarbeiten auf Antrag
* @nicht-modelliert 20000250/p58/abs5: Zuordnung von Rechten an die Gemeinde bei fehlender Straßeninteressentschaft
* § 53 Abs 2 (Gebot der Schonung), Abs 4 Satz 2 (einmalige Geldleistung nach § 65, siehe `AustrianLawLean.TirStrG.Enteignungsverfahren`).
* § 55 (Beiträge auf Grund besonderer Titel), § 56 Abs 3, 4 und 6 (Festsetzung, Auskünfte, Eintreibung).
* § 57a (Technik der Einhebung); § 59 (Duldung des Betretens zur Beweisaufnahme und Kennzeichnung) und § 60 (Bausperre).
* § 58 Abs 2 Satz 3 und 4, Abs 3 Satz 2, Abs 5 (Interessentenstraße).
-/

-- Modultabelle: §§ 50 bis 58 Tiroler Straßengesetz (Gefahr im Verzug, Wasserableitung, Duldung und Vergütung, Unternehmensbeiträge, Maut- und Benutzungsgebühren, Vorarbeiten) | `schwer_strenger`, `senkung_bleibt_zulaessig`, `graeben_und_schutzanlagen_verguetet`

namespace AustrianLawLean.TirStrG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende vorangehenderWerktag)

/-- Stammfassung (§§ 50 bis 52, 56). -/
def giltAb : Datum := ⟨1989, 4, 1⟩

/-- Beginn der §§ 53, 54 und 58 in der heutigen Fassung. -/
def giltAb2014 : Datum := ⟨2014, 1, 1⟩

/-- Beginn der §§ 57, 57b in der heutigen Fassung. -/
def giltAb57 : Datum := ⟨2024, 3, 26⟩

/-! ## §§ 50 bis 52: Sofortmaßnahmen -/

/-- **§ 50 Abs 2 Satz 2**: Bei Gefahr im Verzug **kann** die Behörde die Änderung oder Beseitigung ohne Verfahren veranlassen. Das setzt
    eine Ablagerung entgegen § 50 Abs 1 voraus; ebenso setzt § 52 Abs 2 Satz 2 eine Ableitung auf die Straße voraus (`verbotenerZustand`).
    Ohne diesen Zustand oder ohne Gefahr `nein`, sonst `offen` (Ermessen).
    @key 20000250/p50/abs2
    @key 20000250/p52/abs2/satz2 -/
def ohneVerfahrenVeranlassen (verbotenerZustand : Bool) (gefahrImVerzug : Wertung) : Wertung :=
  if !verbotenerZustand then .nein
  else match gefahrImVerzug with
    | .nein => .nein
    | _ => .offen

/-- **§ 51 Abs 2 lit a**: Auflagen sind auf Antrag vorzuschreiben, soweit die Schutzinteressen dies erfordern.
    @key 20000250/p51/abs2/lita -/
def auflagen (antrag : Bool) (erforderlich : Wertung) : Wertung := if antrag then erforderlich else .nein

/-- **§ 51 Abs 3 Satz 2**: Nur bei Arbeiten ohne die nötige Bewilligung bzw. Anzeige (Satz 1) und bei Gefahr im Verzug **kann** die
    Behörde sie mit Zwangsgewalt einstellen.
    @key 20000250/p51/abs3 -/
def zwangsweiseEinstellen (ohneBewilligungOderAnzeige : Bool) (gefahrImVerzug : Wertung) : Wertung :=
  ohneVerfahrenVeranlassen ohneBewilligungOderAnzeige gefahrImVerzug

/-- **§ 52 Abs 1 und 2**: Ableitungen auf Straßen sind verboten; die sofortige Beendigung ist auf Antrag des Straßenverwalters
    aufzutragen.
    @key 20000250/p52/abs1
    @key 20000250/p52/abs2/satz1 -/
def beendigungsauftrag (leitetAufStrasseAb antrag : Bool) : Bool := leitetAufStrasseAb && antrag

/-! ## §§ 53 und 54: Duldung und Vergütung -/

/-- Die Duldungen des § 53 Abs 1 und § 54 Abs 1. -/
inductive Duldung where
  /-- lit a: freier Abfluss der Niederschlags-, Schmelz- und Reinigungswässer. -/
  | abfluss
  /-- lit b: Herstellung von Ableitungs- und Entwässerungsgräben, Sickergruben. -/
  | graeben
  /-- lit c: Ablagerung von Schnee und Abräummaterial. -/
  | schnee
  /-- § 54: vorübergehende Anlagen zum Schutz der Straße. -/
  | schutzanlage
  deriving DecidableEq, Repr

/-- **§ 53 Abs 3, § 54 Abs 2**: Vergütung der Vermögensnachteile nur bei den Gräben (§ 53 Abs 1 lit b) und den Schutzanlagen (§ 54).
    @key 20000250/p53/abs1
    @key 20000250/p53/abs3
    @key 20000250/p54/abs1
    @key 20000250/p54/abs2 -/
def verguetungsAnspruch : Duldung → Bool
  | .graeben | .schutzanlage => true
  | .abfluss | .schnee => false

/-- Vergütung in Cent am Stichtag (Nachteile nur, wo ein Anspruch besteht); `none` vor dem 1. 1. 2014. -/
def verguetungCent (tag : Datum) (d : Duldung) (nachteilCent : Nat) : Option Nat :=
  if tag.lt giltAb2014 then none else some (if verguetungsAnspruch d then nachteilCent else 0)

/-! ## § 56: Beiträge von Unternehmen -/

/-- **§ 56 Abs 1 und 2**: Der Beitrag ist die Höhe der Mehrkosten, die die besondere Benützung verursacht (Bau bzw. Erhaltung).
    Beide Beträge in Cent: die tatsächlich nötigen und die für den allgemeinen Verkehr.
    @key 20000250/p56/abs1
    @key 20000250/p56/abs2 -/
def beitragCent (kostenMitUnternehmenCent kostenAllgemeinCent : Nat) : Nat := kostenMitUnternehmenCent - kostenAllgemeinCent

/-- Wann ist der Erhaltungsbeitrag nach Abs 2 spätestens fällig? -/
inductive Faelligkeit where
  | nachBeendigung | amEndeJedesJahres
  deriving DecidableEq, Repr

/-- **§ 56 Abs 5 Satz 3**: Nach der voraussichtlichen Dauer der besonderen Benützung: Endet sie spätestens am Jahrestag des Beginns
    (als „nicht länger als ein Jahr“ gelesen, **Lesart**), ist der Beitrag nach der Beendigung zu leisten, sonst am Ende jedes Jahres der Benützung.
    @key 20000250/p56/abs5/satz3 -/
def faelligkeitErhaltung (beginn voraussichtlichesEnde : Datum) : Faelligkeit :=
  if voraussichtlichesEnde.le (beginn.plusJahre 1) then .nachBeendigung else .amEndeJedesJahres

/-! ## § 57: Maut- und Benutzungsgebühren -/

/-- **§ 57 Abs 1**: Der Tatbestand, nach dem eine Maut oder Benutzungsgebühr eingehoben werden kann (die Genehmigung nach § 57b und die
    Abs 2 bis 8 bleiben zu prüfen): erfüllt, wenn keine Mautabgabe zu entrichten ist und die Straße überwiegend dem
    Ausflugsverkehr zu Naturschönheiten dient (lit a) oder einen besonders hohen Aufwand erfordert (lit b).
    @key 20000250/p57/abs1 -/
def gebuehrTatbestandAbs1 (mautabgabeZuEntrichten ausflugsverkehr besondererAufwand : Bool) : Bool :=
  !mautabgabeZuEntrichten && (ausflugsverkehr || besondererAufwand)

/-- **§ 57 Abs 3**: Für denselben Abschnitt und dieselbe Fahrzeugklasse nicht gleichzeitig Maut- und Benutzungsgebühr.
    @key 20000250/p57/abs3 -/
def kombinationsverbotEingehalten (maut benutzung : Bool) : Bool := !(maut && benutzung)

/-- Zeiträume der Benutzungsgebühr. -/
inductive Zeitraum where
  | tag | woche | zehnTage | monat | zweiMonate | jahr
  deriving DecidableEq, Repr

/-- Fahrzeugklassen: schwere Nutzfahrzeuge (Abs 6) oder Pkw, Kleinbusse und leichte gewerbliche Nutzfahrzeuge (Abs 7). -/
inductive Klasse where
  | schwer | leicht
  deriving DecidableEq, Repr

/-- **§ 57 Abs 6 und 7**: Höchstanteil des Tarifs am Jahrestarif in Prozent; `none`, wo der Wortlaut keine Grenze nennt (schwer: kein
    Zehn-Tages- und Zweimonatstarif vorgesehen).
    @key 20000250/p57/abs6/satz2
    @key 20000250/p57/abs7/satz2 -/
def hoechstProzent : Klasse → Zeitraum → Option Nat
  | .schwer, .tag => some 2
  | .schwer, .woche => some 5
  | .schwer, .monat => some 10
  | .leicht, .tag => some 9
  | .leicht, .woche => some 11
  | .leicht, .zehnTage => some 12
  | .leicht, .monat => some 19
  | .leicht, .zweiMonate => some 30
  | _, _ => none

/-- Hält der Tarif (Cent) die Grenze gegenüber dem Jahrestarif (Cent) ein? `ja` heißt nur: Diese Grenze ist eingehalten, nicht, dass die
    Gebühr sonst zulässig ist. `offen`, wo der Wortlaut keine Grenze nennt.
    Kreuzmultiplikation, die Grenze selbst ist zulässig („nicht mehr als“).
    @key 20000250/p57/abs6/satz2
    @key 20000250/p57/abs7/satz2 -/
def tarifGrenzeEingehalten (k : Klasse) (z : Zeitraum) (tarifCent vollTarifCent : Nat) : Wertung :=
  match hoechstProzent k z with
  | none => .offen
  | some p => .ofBool (decide (tarifCent * 100 ≤ p * vollTarifCent))

/-- `tarifGrenzeEingehalten` mit Stichtag: `none` vor dem 26. 3. 2024. -/
def tarifGrenzeEingehaltenAm (tag : Datum) (k : Klasse) (z : Zeitraum) (tarifCent vollTarifCent : Nat) : Option Wertung :=
  if tag.lt giltAb57 then none else some (tarifGrenzeEingehalten k z tarifCent vollTarifCent)

/-- **§ 57 Abs 8 Satz 1**: Die voraussichtlichen Einnahmen dürfen die Aufwendungen nicht übersteigen.
    @key 20000250/p57/abs8/satz1 -/
def einnahmenGrenzeEingehalten (einnahmenCent aufwendungenCent : Nat) : Bool := decide (einnahmenCent ≤ aufwendungenCent)

/-- Die Befreiungen des § 57 Abs 9. -/
inductive Fahrzeugeinsatz where
  /-- lit a: Dienstfahrt von Organen (Bund, Land, Gemeinde, Interessenvertretung), Bergwacht, Wasserwacht, Forst- und Jagdschutz. -/
  | dienstfahrtOrganeOderWachen
  /-- lit b: Einsatzfahrt von Feuerwehr, Rettung, Bergwacht, Wasserwacht, Pannenfahrzeug. -/
  | einsatzfahrt
  /-- Dieselben Fahrzeuge ohne Einsatz: Ob „auf Einsatzfahrten“ für alle der lit b gilt, lässt der Satzbau offen. -/
  | rettungsfahrzeugOhneEinsatz
  /-- lit c: Bewirtschaftung der erschlossenen land- und forstwirtschaftlichen Grundstücke. -/
  | bewirtschaftung
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 57 Abs 9**: Von diesen Fahrzeugen darf keine Gebühr eingehoben werden.
    @key 20000250/p57/abs9 -/
def befreit : Fahrzeugeinsatz → Wertung
  | .sonstige => .nein
  | .rettungsfahrzeugOhneEinsatz => .offen
  | _ => .ja

/-- **§ 57 Abs 10 Satz 3 und 4**: Schuldner ist der Lenker oder der Zulassungsbesitzer; mehrere haften zur ungeteilten Hand.
    Liefert, ob jemand in dieser Stellung schuldet.
    @key 20000250/p57/abs10/satz3-4 -/
def schuldet (lenker zulassungsbesitzer : Bool) : Bool := lenker || zulassungsbesitzer

/-- **§ 57b Abs 5**: Die Genehmigung ist zu widerrufen, wenn die Voraussetzungen nicht mehr vorliegen oder die Einnahmen die Aufwendungen
    erheblich übersteigen.
    @key 20000250/p57b/abs5 -/
def genehmigungWiderrufen (voraussetzungenFallenWeg erheblichUeberstiegen : Wertung) : Wertung :=
  voraussetzungenFallenWeg.oder erheblichUeberstiegen

/-- **§ 57 Abs 4**: Keine unterschiedliche Behandlung aufgrund Staatsangehörigkeit, Niederlassungs- oder Zulassungsstaat oder Ausgangs-
    und Zielpunkt der Fahrt.
    @key 20000250/p57/abs4 -/
def ohneMerkmalNachAbs4 (nachStaatsangehoerigkeit nachNiederlassung nachZulassung nachStartOderZiel : Bool) : Bool :=
  !(nachStaatsangehoerigkeit || nachNiederlassung || nachZulassung || nachStartOderZiel)

/-- **§ 57b Abs 2 und 3**: Die Genehmigung ist zu erteilen, wenn die Einhebungsvoraussetzungen (bei Mautgebühren Abs 1 bis 4, bei
    Benutzungsgebühren Abs 1 bis 7) vorliegen, die Höhe Abs 8 nicht widerspricht und das System der Einhebung § 57a erfüllt. Sind alle
    drei `ja`, ist zu genehmigen; fehlt eine feststehend, ergibt sich aus diesem Absatz keine Pflicht (`nein`).
    @key 20000250/p57b/abs2
    @key 20000250/p57b/abs3 -/
def genehmigungZuErteilen (voraussetzungen hoeheZulaessig systemGenuegt : Wertung) : Wertung :=
  voraussetzungen.und (hoeheZulaessig.und systemGenuegt)

/-! ## § 58: Vorarbeiten auf fremden Grundstücken -/

/-- **§ 58 Abs 1**: Bei Vorarbeiten dürfen Bäume, Sträucher und Pflanzen nur beseitigt werden, soweit dies **unbedingt** erforderlich ist.
    @key 20000250/p58/abs1 -/
def pflanzenBeseitigen (vorarbeitFuerStrasse : Bool) (unbedingtErforderlich : Wertung) : Wertung :=
  if vorarbeitFuerStrasse then unbedingtErforderlich else .nein

/-- **§ 58 Abs 2 Satz 2**: Die Vorarbeiten sind mindestens zwei Wochen (14 Tage) vorher bekanntzumachen. Rückwärtsfrist: Fällt der letzte
    Tag auf einen freien Tag, ist zwischen vorangehendem Werktag und rechnerischem Tag `offen` (wie `AustrianLawLean.TirStrG.Anrainer.anzeigeRechtzeitig`).
    `none` vor dem 1. 1. 2014.
    @key 20000250/p58/abs2 -/
def bekanntmachungRechtzeitig (k : Fristkalender) (bekanntgemacht beginn : Datum) : Option Wertung :=
  if bekanntgemacht.lt giltAb2014 || beginn.jahr < 2000 then none
  else some ((Ende.aus (vorangehenderWerktag k (beginn.toTag - 14)) (beginn.toTag - 14)).rechtzeitig bekanntgemacht.toTag)

/-- **§ 58 Abs 4**: Vergütung der Nachteile aus der Benützung für Vorarbeiten (in sinngemäßer Anwendung des § 65).
    @key 20000250/p58/abs4 -/
def vorarbeitenVerguetungsAnspruch (benuetzt nachteil : Bool) : Bool := benuetzt && nachteil

/-! ## Sätze -/

/-- **Nur die Gräben und die Schutzanlagen werden vergütet; Abfluss und Schnee nicht.** -/
theorem graeben_und_schutzanlagen_verguetet (d : Duldung) : verguetungsAnspruch d = true ↔ d = .graeben ∨ d = .schutzanlage := by
  cases d <;> simp [verguetungsAnspruch]

/-- **Für Tag, Woche und Monat sind die Grenzen bei schweren Nutzfahrzeugen strenger als bei leichten.** -/
theorem schwer_strenger (z : Zeitraum) (s l : Nat) (hs : hoechstProzent .schwer z = some s) (hl : hoechstProzent .leicht z = some l) : s < l := by
  cases z <;> simp_all [hoechstProzent] <;> omega

/-- **Senkt man einen zulässigen Tarif, bleibt er zulässig.** -/
theorem senkung_bleibt_zulaessig (k : Klasse) (z : Zeitraum) (t t' v : Nat) (ht : t' ≤ t) (h : tarifGrenzeEingehalten k z t v = .ja) :
    tarifGrenzeEingehalten k z t' v = .ja := by
  unfold tarifGrenzeEingehalten at h ⊢
  cases hp : hoechstProzent k z with
  | none => simp [hp] at h
  | some p =>
    simp only [hp] at h ⊢
    by_cases hh : t * 100 ≤ p * v
    · have h' : t' * 100 ≤ p * v := by omega
      simp [Wertung.ofBool, h']
    · simp [Wertung.ofBool, hh] at h

/-! ## Beispiele -/

example : ohneVerfahrenVeranlassen true .nein = .nein ∧ ohneVerfahrenVeranlassen true .ja = .offen ∧ ohneVerfahrenVeranlassen false .ja = .nein ∧ zwangsweiseEinstellen true .offen = .offen ∧ zwangsweiseEinstellen false .ja = .nein ∧ zwangsweiseEinstellen true .ja = .offen ∧
    zwangsweiseEinstellen true .nein = .nein := by decide
example : auflagen true .ja = .ja ∧ auflagen false .ja = .nein ∧ auflagen true .offen = .offen := by decide
example : beendigungsauftrag true true = true ∧ beendigungsauftrag true false = false ∧ beendigungsauftrag false true = false := by decide
example : verguetungCent ⟨2014, 1, 1⟩ .graeben 5000 = some 5000 ∧ verguetungCent ⟨2014, 1, 1⟩ .schnee 5000 = some 0 ∧
    verguetungCent ⟨2013, 12, 31⟩ .graeben 5000 = none := by decide
example : verguetungsAnspruch .schutzanlage = true := (graeben_und_schutzanlagen_verguetet _).2 (Or.inr rfl)
example : beitragCent 12000 10000 = 2000 ∧ beitragCent 8000 10000 = 0 := by decide
example : faelligkeitErhaltung ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = .nachBeendigung ∧
    faelligkeitErhaltung ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = .amEndeJedesJahres := by decide
example : gebuehrTatbestandAbs1 false true false = true ∧ gebuehrTatbestandAbs1 false false true = true ∧ gebuehrTatbestandAbs1 true true true = false ∧
    gebuehrTatbestandAbs1 false false false = false := by decide
example : kombinationsverbotEingehalten true true = false ∧ kombinationsverbotEingehalten true false = true := by decide
example : tarifGrenzeEingehalten .leicht .tag 900 10000 = .ja ∧ tarifGrenzeEingehalten .leicht .tag 901 10000 = .nein ∧
    tarifGrenzeEingehalten .schwer .monat 1000 10000 = .ja ∧ tarifGrenzeEingehalten .schwer .monat 1001 10000 = .nein ∧
    tarifGrenzeEingehalten .leicht .zweiMonate 3000 10000 = .ja ∧ tarifGrenzeEingehalten .leicht .zehnTage 1201 10000 = .nein ∧
    tarifGrenzeEingehalten .leicht .woche 1100 10000 = .ja ∧ tarifGrenzeEingehalten .schwer .woche 501 10000 = .nein ∧
    tarifGrenzeEingehalten .schwer .zehnTage 1 10000 = .offen ∧ tarifGrenzeEingehalten .leicht .jahr 1 1 = .offen ∧
    tarifGrenzeEingehaltenAm ⟨2024, 3, 25⟩ .leicht .tag 1 100 = none ∧ tarifGrenzeEingehaltenAm ⟨2024, 3, 26⟩ .schwer .tag 2 100 = some .ja := by decide
example : (2 : Nat) < 9 := schwer_strenger .tag 2 9 rfl rfl
example : tarifGrenzeEingehalten .leicht .monat 1500 10000 = .ja := senkung_bleibt_zulaessig .leicht .monat 1900 1500 10000 (by decide) (by decide)
example : ohneMerkmalNachAbs4 false false false false = true ∧ ohneMerkmalNachAbs4 true false false false = false ∧
    ohneMerkmalNachAbs4 false true false false = false ∧ ohneMerkmalNachAbs4 false false true false = false ∧
    ohneMerkmalNachAbs4 false false false true = false := by decide
example : genehmigungZuErteilen .ja .ja .ja = .ja ∧ genehmigungZuErteilen .nein .ja .ja = .nein ∧ genehmigungZuErteilen .ja .nein .ja = .nein ∧
    genehmigungZuErteilen .ja .ja .nein = .nein ∧ genehmigungZuErteilen .ja .offen .ja = .offen := by decide
example : einnahmenGrenzeEingehalten 100 100 = true ∧ einnahmenGrenzeEingehalten 101 100 = false := by decide
example : befreit .sonstige = .nein ∧ befreit .einsatzfahrt = .ja ∧ befreit .dienstfahrtOrganeOderWachen = .ja ∧
    befreit .bewirtschaftung = .ja ∧ befreit .rettungsfahrzeugOhneEinsatz = .offen := by decide
example : schuldet false true = true ∧ schuldet true false = true ∧ schuldet false false = false := by decide
example : genehmigungWiderrufen .nein .nein = .nein ∧ genehmigungWiderrufen .ja .nein = .ja ∧ genehmigungWiderrufen .nein .offen = .offen := by decide
example : pflanzenBeseitigen true .nein = .nein ∧ pflanzenBeseitigen true .offen = .offen ∧ pflanzenBeseitigen false .ja = .nein := by decide
example : bekanntmachungRechtzeitig {} ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧ bekanntmachungRechtzeitig {} ⟨2026, 3, 3⟩ ⟨2026, 3, 16⟩ = some .nein ∧
    bekanntmachungRechtzeitig {} ⟨2013, 12, 31⟩ ⟨2014, 2, 1⟩ = none := by decide +kernel
/- 14 Tage vor dem 15. 3. 2026 ist Sonntag, der 1. 3.: am Sonntag selbst ist offen. -/
example : bekanntmachungRechtzeitig {} ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = some .offen ∧
    bekanntmachungRechtzeitig {} ⟨2026, 2, 27⟩ ⟨2026, 3, 15⟩ = some .ja := by decide +kernel
example : vorarbeitenVerguetungsAnspruch true true = true ∧ vorarbeitenVerguetungsAnspruch true false = false ∧
    vorarbeitenVerguetungsAnspruch false true = false := by decide

end AustrianLawLean.TirStrG.Pflichten

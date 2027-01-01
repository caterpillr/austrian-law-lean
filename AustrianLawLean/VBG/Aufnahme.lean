import AustrianLawLean.BDG.Zuteilung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsbedienstete des Bundes: Aufnahmeerfordernisse, Übernahme, Personalverzeichnis (§§ 3 bis 3b, 4b VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 3 (`NOR40265654`), § 3a (`NOR40033160`), § 3b (`NOR40093674`), § 4b (`NOR40265655`). Personenkreis: Vertragsbedienstete des Bundes;
§ 3 Abs 4 und 5 gelten nach Abs 6 für alle Neuaufnahmen in den Bundesdienst, § 3b nach Abs 5 für alle Bundesbediensteten, die
nicht Beamte sind.

Zitate:
* **§ 3 Abs 1 VBG (Auszug):** „Als Vertragsbedienstete dürfen nur Personen aufgenommen werden, bei denen nachstehende Voraussetzungen zutreffen:“ „die volle Handlungsfähigkeit,“ „ein Lebensalter von mindestens 15 Jahren.“
* **§ 3 Abs 1b VBG:** „Das Erfordernis der vollen Handlungsfähigkeit gemäß Abs. 1 Z 2 kann im Einzelfall entfallen, wenn die für die vorgesehene Verwendung erforderliche Handlungsfähigkeit vorliegt.“
* **§ 3 Abs 2 VBG:** „Wenn geeignete Bewerber, die das betreffende Erfordernis erfüllen, nicht zur Verfügung stehen, kann der Dienstgeber vom Erfordernis der österreichischen Staatsbürgerschaft in begründeten Ausnahmefällen absehen.“
* **§ 3 Abs 4 VBG (Auszug):** „Die Personalstelle hat vor jeder Neuaufnahme unverzüglich eine Strafregisterauskunft gemäß § 9 des Strafregistergesetzes 1968, BGBl. Nr. 277, einzuholen und schriftlich dokumentiert zu verarbeiten.“
* **§ 3 Abs 7 VBG (Auszug):** „hat diese Person vor dem erstmaligen Dienstantritt eine Sicherheitserklärung hinsichtlich ihres einwandfreien Leumunds wahrheitsgemäß auszufüllen und zu unterfertigen.“
* **§ 3a VBG:** „so ist er vom Zeitpunkt der Übernahme an so zu behandeln, als ob er schon während der Zeit des früheren Dienstverhältnisses Vertragsbediensteter nach diesem Bundesgesetz gewesen wäre.“
* **§ 3b Abs 2 VBG (Auszug):** „ist das anfordernde Ressort nach Ablauf von drei Monaten nach dem Einlangen der Anforderung berechtigt, mit Wirksamkeit ab dem nächstfolgenden Monatsersten in das zu diesem Zeitpunkt aufrechte Dienstverhältnis mit dem Vertragsbediensteten anstelle des abgebenden Ressorts einzutreten.“
* **§ 4b Abs 4 VBG:** „Abs. 1 bis 3 sind auf Vertragsbedienstete jener Dienststellen im Bereich des Bundesministeriums für Inneres und des Bundesministeriums für Landesverteidigung nicht anzuwenden, die mit Aufgaben des Staatsschutzes oder Nachrichtendienstes befasst sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: `ris.py judikatur "VBG §3"` (3 Treffer, gelesen), `"VBG §3a"`, `"VBG §3b"` und `"VBG §4b"` (je 0 Treffer in den Rechtssätzen), Gericht Justiz. VwGH und VfGH nicht abgefragt. Die drei Treffer zu § 3 betreffen die Einreihung und Sonderverträge
(RS0031453), die Fortzahlung bei einer Kaderübung (RS0059875) und die Lehrbefähigung (RS0081595), nicht die Aufnahmeerfordernisse des § 3.

## Spannungen

Keine zwischen Wortlaut und Rechtsprechung festgestellt. **Lesart:** Das Absehen von der Staatsbürgerschaft (§ 3 Abs 2) bei einer Verwendung nach § 6c Abs 1 („ausschließlich“ Österreicherinnen und Österreichern zuzuweisen) ist offen.

## Befunde

* Vor Vollendung des 15. Lebensjahres darf niemand aufgenommen werden (`vbg_unter_fuenfzehn_nie`).

## Annahmen

* Das Lebensalter richtet sich nach § 903 ABGB: Das 15. Lebensjahr ist mit Beginn des 15. Geburtstags vollendet.
* Für § 3b wird der Zeitpunkt wie in `BDG.Zuteilung.monatserstNachDreiMonaten` gerechnet (der Monatserste nach dem Ablauf von drei Monaten nach dem Einlangen).

## Nicht modelliert

* Die persönliche und fachliche Eignung, die Bedingungen besonderer Vorschriften und der begründete Ausnahmefall sind Wertungen des Aufrufers.
* Das Muster der Sicherheitserklärung: Sicherheitserklärungs-V, BGBl. II Nr. 386/2024 (Bildungsbereich, Muster in der Anlage als PDF, nicht ausgewertet).

## Mutation

Überlebt sind das Vertauschen der beiden Werte in der kommutativen Wertungs-Verknüpfung und Änderungen an Musterwerten ohne Einfluss (Staatsbürgerschaft bei Arbeitsmarktzugang, Daten weit über der Altersgrenze).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 3a, 3b, 4b VBG (Aufnahmeerfordernisse, Strafregisterauskunft, Übernahme, Personalverzeichnis) | `vbg_unter_fuenfzehn_nie`, `vbg_hoheitlich_braucht_staatsbuergerschaft`, `vbg_laengere_ressortzuteilung_nur_mit_zustimmung`

namespace AustrianLawLean.VBG.Aufnahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Aufnahmeerfordernisse (§ 3 Abs 1 bis 2)

@nicht-modelliert p3/abs2/satz2: Anmerkung des RIS zum aufgehobenen Abs 3, keine Regel
-/

/-- Angaben zur Bewerbung. -/
structure Bewerbung where
  /-- Verwendung nach § 6c Abs 1 (hoheitlich, besondere Verbundenheit zu Österreich). -/
  verwendungNachParagraph6c : Bool
  /-- Österreichische Staatsbürgerschaft. -/
  oesterreicher : Bool
  /-- Unbeschränkter Zugang zum österreichischen Arbeitsmarkt. -/
  arbeitsmarktzugang : Bool
  /-- Keine geeigneten Bewerber, die das Erfordernis erfüllen. -/
  keineGeeignetenMitErfordernis : Bool
  /-- Begründeter Ausnahmefall (Abs 2). -/
  begruendeterAusnahmefall : Wertung.Wertung
  /-- Volle Handlungsfähigkeit. -/
  volleHandlungsfaehigkeit : Bool
  /-- Die für die vorgesehene Verwendung erforderliche Handlungsfähigkeit liegt vor. -/
  erforderlicheHandlungsfaehigkeit : Bool
  /-- Persönliche und fachliche Eignung und Bedingungen besonderer Vorschriften (ohne die Deutschkenntnisse). -/
  eignung : Wertung.Wertung
  /-- Deutschkenntnisse in Wort und Schrift im für die Verwendung erforderlichen Ausmaß (Abs 1a). -/
  deutschAusreichend : Wertung.Wertung
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Tag der Aufnahme. -/
  aufnahme : Datum

/-- Ergebnis der Prüfung nach § 3 Abs 1 bis 2. -/
inductive Aufnahmeergebnis where
  /-- Alle Erfordernisse erfüllt. -/
  | erfuellt
  /-- Ein Erfordernis fehlt, eine Ausnahme kommt nicht in Betracht: die Aufnahme ist unzulässig. -/
  | nichtErfuellt
  /-- Nur eine Ermessensausnahme („kann“) hilft: der Dienstgeber darf, muss aber nicht. -/
  | ausnahmeMoeglich
  /-- Der Text entscheidet es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 4: Das 15. Lebensjahr am Aufnahmetag vollendet. @key p3/abs1/z4 -/
def mindestalterErfuellt (geburt aufnahme : Datum) : Bool := vollendetAmAnfang geburt aufnahme 15

example : mindestalterErfuellt ⟨2012, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧ mindestalterErfuellt ⟨2012, 3, 10⟩ ⟨2027, 3, 9⟩ = false := by
  decide

/-- Teilprüfung Staatsbürgerschaft (§ 3 Abs 1 Z 1 und Abs 2): Bei Verwendungen nach § 6c Abs 1 die österreichische
    Staatsbürgerschaft; bei sonstigen sie oder der unbeschränkte Zugang zum Arbeitsmarkt. Das Absehen (Abs 2) ist Ermessen. Bei einer
    Verwendung nach § 6c stößt es an dessen „ausschließlich“ Österreichern zuzuweisen: dann offen.
    @key p3/abs1/z1/lita @key p3/abs1/z1/litb @key p3/abs2/satz1 -/
def staatsangehoerigkeitErfordernis (b : Bewerbung) : Aufnahmeergebnis :=
  if b.oesterreicher || (!b.verwendungNachParagraph6c && b.arbeitsmarktzugang) then .erfuellt
  else if !b.keineGeeignetenMitErfordernis || b.begruendeterAusnahmefall == .nein then .nichtErfuellt
  else if b.verwendungNachParagraph6c || b.begruendeterAusnahmefall == .offen then .offen
  else .ausnahmeMoeglich

/-- Teilprüfung Handlungsfähigkeit (Abs 1 Z 2, Abs 1b: „kann im Einzelfall entfallen“). @key p3/abs1/z2 @key p3/abs1b -/
def handlungsfaehigkeit (b : Bewerbung) : Aufnahmeergebnis :=
  if b.volleHandlungsfaehigkeit then .erfuellt
  else if b.erforderlicheHandlungsfaehigkeit then .ausnahmeMoeglich else .nichtErfuellt

/-- Teilprüfung Eignung samt Deutsch (Abs 1 Z 3, Abs 1a). @key p3/abs1/z3 @key p3/abs1a/satz1 @key p3/abs1a/satz2 -/
def eignung (b : Bewerbung) : Aufnahmeergebnis :=
  match Wertung.Wertung.und b.eignung b.deutschAusreichend with
  | .ja => .erfuellt
  | .nein => .nichtErfuellt
  | .offen => .offen

/-- Zusammenfassung der Teilprüfungen: ein Fehlen schlägt alles, dann offen, dann Ermessensausnahme. -/
def zusammen (xs : List Aufnahmeergebnis) : Aufnahmeergebnis :=
  if xs.contains .nichtErfuellt then .nichtErfuellt
  else if xs.contains .offen then .offen
  else if xs.contains .ausnahmeMoeglich then .ausnahmeMoeglich
  else .erfuellt

/-- § 3 Abs 1 bis 2: Dürfen die Voraussetzungen als erfüllt gelten? @key p3/abs1/satz1 -/
def aufnahme (b : Bewerbung) : Aufnahmeergebnis :=
  zusammen [staatsangehoerigkeitErfordernis b, handlungsfaehigkeit b, eignung b,
    if mindestalterErfuellt b.geburt b.aufnahme then .erfuellt else .nichtErfuellt]

/-- Muster: Österreicherin, volle Handlungsfähigkeit, geeignet, 30 Jahre. -/
def vbgBewerbungMuster : Bewerbung :=
  { verwendungNachParagraph6c := false, oesterreicher := true, arbeitsmarktzugang := true, keineGeeignetenMitErfordernis := false,
    begruendeterAusnahmefall := .offen, volleHandlungsfaehigkeit := true, erforderlicheHandlungsfaehigkeit := true,
    eignung := .ja, deutschAusreichend := .ja, geburt := ⟨1997, 5, 5⟩, aufnahme := ⟨2027, 2, 1⟩ }

/-- Befund: Wer noch nicht 15 ist, darf nicht aufgenommen werden, gleich was sonst vorliegt. -/
theorem vbg_unter_fuenfzehn_nie (b : Bewerbung) (h : mindestalterErfuellt b.geburt b.aufnahme = false) :
    aufnahme b = .nichtErfuellt := by
  simp [aufnahme, zusammen, h]

/-- Befund: Für eine hoheitliche Verwendung reicht der Zugang zum Arbeitsmarkt nicht; ohne Staatsbürgerschaft und ohne Mangel an
    geeigneten Bewerbern ist die Aufnahme unzulässig. -/
theorem vbg_hoheitlich_braucht_staatsbuergerschaft :
    aufnahme { vbgBewerbungMuster with verwendungNachParagraph6c := true, oesterreicher := false } = .nichtErfuellt ∧
    aufnahme { vbgBewerbungMuster with verwendungNachParagraph6c := false, oesterreicher := false } = .erfuellt := by
  decide

/-- Beispiele (alle Ausgänge). -/
example :
    aufnahme vbgBewerbungMuster = .erfuellt ∧
    aufnahme { vbgBewerbungMuster with oesterreicher := false, arbeitsmarktzugang := false } = .nichtErfuellt ∧
    aufnahme { vbgBewerbungMuster with oesterreicher := false, arbeitsmarktzugang := false, keineGeeignetenMitErfordernis := true, begruendeterAusnahmefall := .ja } = .ausnahmeMoeglich ∧
    aufnahme { vbgBewerbungMuster with oesterreicher := false, arbeitsmarktzugang := false, keineGeeignetenMitErfordernis := true } = .offen ∧
    aufnahme { vbgBewerbungMuster with oesterreicher := false, verwendungNachParagraph6c := true, keineGeeignetenMitErfordernis := true, begruendeterAusnahmefall := .ja } = .offen ∧
    aufnahme { vbgBewerbungMuster with oesterreicher := false, arbeitsmarktzugang := false, keineGeeignetenMitErfordernis := true, begruendeterAusnahmefall := .nein } = .nichtErfuellt ∧
    aufnahme { vbgBewerbungMuster with volleHandlungsfaehigkeit := false } = .ausnahmeMoeglich ∧
    aufnahme { vbgBewerbungMuster with volleHandlungsfaehigkeit := false, erforderlicheHandlungsfaehigkeit := false } = .nichtErfuellt ∧
    aufnahme { vbgBewerbungMuster with eignung := .offen } = .offen ∧
    aufnahme { vbgBewerbungMuster with deutschAusreichend := .nein } = .nichtErfuellt ∧
    aufnahme { vbgBewerbungMuster with deutschAusreichend := .nein, volleHandlungsfaehigkeit := false } = .nichtErfuellt := by
  decide

/-! ## Strafregisterauskunft und Sicherheitserklärung (§ 3 Abs 4 bis 8)

@nicht-modelliert p3/abs5: Löschpflicht nach der Überprüfung ohne weitere Voraussetzung und ohne Frist
@nicht-modelliert p3/abs7/satz2: Zweck der Sicherheitserklärung, keine Rechtsfolge
@nicht-modelliert p3/abs8: Verordnungsermächtigung
-/

/-- Die Abfragen vor einer Neuaufnahme. -/
inductive Abfrage where
  /-- Strafregisterauskunft nach § 9 Strafregistergesetz 1968. -/
  | paragraph9
  /-- Auskunft nach § 9a Strafregistergesetz 1968 (Kinder und Jugendliche). -/
  | paragraph9a
  /-- Vorwarnungen nach Art 56a der Richtlinie 2005/36/EG im IMI. -/
  | imiVorwarnungen
  deriving DecidableEq, Repr

/-- § 3 Abs 4 und 6: Bei jeder Neuaufnahme in den Bundesdienst die Auskunft nach § 9; an einer Einrichtung für Kinder und
    Jugendliche zusätzlich nach § 9a und die Abfrage der Vorwarnungen. Ohne Neuaufnahme keine.
    @key p3/abs4/satz1 @key p3/abs4/satz2 @key p3/abs6 -/
def abfragen (neuaufnahme einrichtungFuerKinder : Bool) : List Abfrage :=
  if !neuaufnahme then []
  else if einrichtungFuerKinder then [.paragraph9, .paragraph9a, .imiVorwarnungen] else [.paragraph9]

example : abfragen false true = [] ∧ abfragen true false = [.paragraph9] ∧
    abfragen true true = [.paragraph9, .paragraph9a, .imiVorwarnungen] := by decide

/-- Was die Person nach Abs 7 tun muss. -/
structure Sicherheitserklaerung where
  /-- Vor dem erstmaligen Dienstantritt wahrheitsgemäß ausfüllen und unterfertigen. -/
  vorErstemDienstantritt : Bool
  /-- Auf die Rechtsfolgen des § 34 Abs 2 lit a ist gesondert hinzuweisen. -/
  hinweisAufEntlassung : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 7: Die Pflicht zur Sicherheitserklärung bei neu Aufgenommenen an einer Einrichtung für Kinder und Jugendliche.
    @key p3/abs7/satz1 @key p3/abs7/satz3 -/
def sicherheitserklaerung (neuaufnahme einrichtungFuerKinder : Bool) : Option Sicherheitserklaerung :=
  if neuaufnahme && einrichtungFuerKinder then some ⟨true, true⟩ else none

example : sicherheitserklaerung true true = some ⟨true, true⟩ ∧ sicherheitserklaerung true false = none ∧
    sicherheitserklaerung false true = none := by decide

/-! ## Übernahme (§§ 3a, 3b) -/

/-- § 3a: Wird jemand aus einem Bundesdienstverhältnis, für das das VBG nicht galt, in eines unter dem VBG übernommen, ist er so
    zu behandeln, als wäre er schon früher Vertragsbediensteter gewesen.
    @key p3a/t1 -/
def fruehereZeitAlsVertragsbediensteter (fruehererBundesdienstOhneVbg uebernommenUnterVbg : Bool) : Option Bool :=
  if fruehererBundesdienstOhneVbg && uebernommenUnterVbg then some true else none

example : fruehereZeitAlsVertragsbediensteter true true = some true ∧ fruehereZeitAlsVertragsbediensteter false true = none ∧
    fruehereZeitAlsVertragsbediensteter true false = none := by decide

/-- § 3b Abs 1 Satz 1 und Abs 3 Satz 1: Spätester Beginn der Dienstzuteilung auf Anforderung eines anderen Ressorts (auch des
    Rechnungshofs), wenn die oder der Vertragsbedienstete die Übernahme anstrebt.
    @key p3b/abs1/satz1 @key p3b/abs3/satz1 @key p3b/abs5 -/
def zuteilungSpaetestens (strebtUebernahmeAn angefordert : Bool) (einlangen : Datum) : Option Datum :=
  if strebtUebernahmeAn && angefordert then some (BDG.Zuteilung.monatserstNachDreiMonaten einlangen) else none

example : zuteilungSpaetestens true true ⟨2027, 1, 15⟩ = some ⟨2027, 5, 1⟩ ∧ zuteilungSpaetestens false true ⟨2027, 1, 15⟩ = none ∧
    zuteilungSpaetestens true false ⟨2027, 1, 15⟩ = none := by decide

/-- § 3b Abs 1 Satz 2 und 3, Abs 3 Satz 2 und 3: Bis zu drei Monaten (Rechnungshof: einem Jahr) ist der Zuteilung zu
    entsprechen, länger nur mit Zustimmung des abgebenden Ressorts (wie `BDG.Zuteilung.verlangteZuteilung`).
    @key p3b/abs1/satz2 @key p3b/abs1/satz3 @key p3b/abs3/satz2 @key p3b/abs3/satz3 -/
def verlangteZuteilung (rechnungshof : Bool) (monate : Nat) (zustimmungAbgebend : Bool) : BDG.Zuteilung.Anforderungsfolge :=
  BDG.Zuteilung.verlangteZuteilung rechnungshof monate zustimmungAbgebend

/-- Befund: Eine Ressortzuteilung über drei Monate braucht die Zustimmung des abgebenden Ressorts; zum Rechnungshof erst über
    ein Jahr. -/
theorem vbg_laengere_ressortzuteilung_nur_mit_zustimmung :
    verlangteZuteilung false 4 false = .nurMitZustimmungAbgebend ∧ verlangteZuteilung false 3 false = .zuEntsprechen ∧
    verlangteZuteilung true 12 false = .zuEntsprechen ∧ verlangteZuteilung true 13 false = .nurMitZustimmungAbgebend := by
  decide

/-- § 3b Abs 2: Der früheste Tag, mit dem das anfordernde Ressort in das Dienstverhältnis eintreten darf (kein Zustimmungserfordernis
    des abgebenden Ressorts).
    @key p3b/abs2 -/
def fruehesterEintritt (strebtUebernahmeAn angefordert : Bool) (einlangen : Datum) : Option Datum :=
  zuteilungSpaetestens strebtUebernahmeAn angefordert einlangen

example : fruehesterEintritt true true ⟨2027, 2, 1⟩ = some ⟨2027, 6, 1⟩ := by decide

/-- § 3b Abs 4: Verlangt der Rechnungshof mit Zustimmung der oder des Vertragsbediensteten die Übernahme, darf er ab dem
    Monatsersten nach dem Ende der Dienstzuteilung eintreten (wie `BDG.Zuteilung.versetzungRechnungshof`).
    @key p3b/abs4 -/
def eintrittRechnungshof (zustimmung : Bool) (zuteilungEnde : Datum) : Option Datum :=
  BDG.Zuteilung.versetzungRechnungshof zustimmung zuteilungEnde

example : eintrittRechnungshof true ⟨2027, 6, 30⟩ = some ⟨2027, 7, 1⟩ ∧ eintrittRechnungshof false ⟨2027, 6, 30⟩ = none := by decide

/-! ## Personalverzeichnis (§ 4b)

@nicht-modelliert p4b/abs1/satz2: Zulässigkeit getrennter Verzeichnisse, ohne weitere Rechtsfolge
@nicht-modelliert p4b/abs2: Gliederung des Verzeichnisses nach Entlohnungs- und Bewertungsgruppen, Inhaltsvorgabe
@nicht-modelliert p4b/abs3/satz1: Einleitung der Liste der anzuführenden Daten
@nicht-modelliert p4b/abs3/z1: Inhaltsvorgabe (Name und Geburtsdatum)
@nicht-modelliert p4b/abs3/z3: Inhaltsvorgabe (Dienstantrittstag)
@nicht-modelliert p4b/abs3/z4: Inhaltsvorgabe (Wirksamkeit der Aufnahme in die Gruppe)
@nicht-modelliert p4b/abs3/z5: Inhaltsvorgabe (Entlohnungsstufe und Vorrückungstag)
@nicht-modelliert p4b/abs3/z6: Inhaltsvorgabe (Dienststelle)
-/

/-- § 4b Abs 1 Satz 1 und Abs 4: Ist die Vertragsbedienstete ins Personalverzeichnis aufzunehmen, das zur Einsicht steht? Nicht
    bei Dienststellen des Innen- oder Verteidigungsministeriums mit Aufgaben des Staatsschutzes oder Nachrichtendienstes.
    @key p4b/abs1/satz1 @key p4b/abs4 -/
def personalverzeichnisZuFuehren (bmiOderBmlv staatsschutzOderNachrichtendienst : Bool) : Bool :=
  !(bmiOderBmlv && staatsschutzOderNachrichtendienst)

example : personalverzeichnisZuFuehren true true = false ∧ personalverzeichnisZuFuehren true false = true ∧
    personalverzeichnisZuFuehren false true = true := by decide

end AustrianLawLean.VBG.Aufnahme

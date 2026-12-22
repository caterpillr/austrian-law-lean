import AustrianLawLean.EO.Vermoegensrecht326
import AustrianLawLean.EO.Versteigerung133
import AustrianLawLean.EO.Fristart78

/-!
# Freihandverkauf einer Liegenschaft durch den Verwalter (§ 335 EO)

Wann das Exekutionsgericht die Exekutionsbewilligung im Grundbuch anmerkt, wenn das gepfändete Recht den Anspruch auf Einverleibung des Eigentums an einer Liegenschaft erfasst, und was die Anmerkung nach § 138 bewirkt (Abs 1); binnen welcher Frist und zu welchem Preis der Verwalter die Liegenschaft verkaufen darf und wann er den Gläubiger verständigt (Abs 2); bis wann der Gläubiger danach Zwangsverwaltung oder Zwangsversteigerung beantragen kann, wem der Verwalter die Liegenschaft übergibt und in welchem Rang die neue Anmerkung steht (Abs 3); wann er sie dem Verpflichteten überlässt (Abs 4); wann die Anmerkung gelöscht wird (Abs 5); dass das alles für Superädifikate sinngemäß gilt (Abs 6). Die Wirkungen der Anmerkung rechnet das Modul über `Versteigerung133.wirkung138`, `Versteigerung133.vorrang138` und `Versteigerung133.unwirksam138`, den Rang der Anmerkung nach § 98 Abs 1 und § 137 Abs 1 über `Zwangsverwaltung97.wirkung98` und `Versteigerung133.wirkung138` (`mitRang97`, `mitRang133`), die drei Monate über `Grundlagen.Datum.plusMonate` und `Bewilligung7.rahmen7`, die Lesarten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 335 (`NOR40233855`).

Zitierte Normen außerhalb der Fassung: EO § 98 Abs 1, 2 und 4 (`NOR40233604`, in `Zwangsverwaltung97`, über `Zwangsverwaltung97.wirkung98` und `Zwangsverwaltung97.eigentum98`), § 135 (`NOR40009504`, nur im Docstring von `wirkung335`), § 135a (`NOR40233703`, in `Versteigerung133`, über `Versteigerung133.eigentum135a`), § 137 Abs 1 (`NOR40009506`, in `Versteigerung133`, nur im Text zum Rang), § 138 (`NOR40233693`, in `Versteigerung133`, über `Versteigerung133.wirkung138`, `Versteigerung133.vorrang138` und `Versteigerung133.unwirksam138`), § 327 Abs 1 Satz 2 (`NOR40233847`, in `Vermoegensrecht326`, nur im Docstring von `Person335`), § 328 (`NOR40233848`, in `Vermoegensrecht326`, nur in den Spannungen); ZPO § 126 (`NOR40138482`, über `Bewilligung7.rahmen7` und `Fristart78.ende78`).

Zitate:
* **§ 335 EO:**
  * § 335 Abs 1 Satz 1: „Erfasst das gepfändete Vermögensrecht den Anspruch des Verpflichteten auf Einverleibung des Eigentumsrechts an einer Liegenschaft, so hat das Exekutionsgericht auf Antrag des Verwalters die Anmerkung der Exekutionsbewilligung unter Angabe der Person des Verwalters und der betriebenen Forderung im Grundbuch zu veranlassen (Anmerkung nach § 335 Abs. 1 EO), sobald der Verpflichtete außerbücherlich Eigentum erworben hat oder die Liegenschaft sowie die für die Einverleibung des Eigentumsrechts des Verpflichteten erforderlichen Urkunden dem Verwalter übergeben wurden.“
  * § 335 Abs 1 Satz 2: „§ 138 gilt sinngemäß.“
  * § 335 Abs 2 Satz 1: „Der Verwalter ist zum Verkauf der Liegenschaft binnen drei Monaten ab dem außerbücherlichen Eigentumserwerb des Verpflichteten oder ab der Übernahme der Liegenschaft sowie der Übernahme der für die Einverleibung des Eigentumsrechts des Verpflichteten erforderlichen Urkunden berechtigt; die Frist beginnt nicht vor der Zustellung der Exekutionsbewilligung an den Verwalter.“
  * § 335 Abs 2 Satz 2: „Der Kaufpreis darf den Schätzwert der Liegenschaft nicht unterschreiten.“
  * § 335 Abs 2 Satz 3: „Wird innerhalb der Frist kein Kaufvertrag abgeschlossen, so hat der Verwalter den betreibenden Gläubiger vom Unterbleiben des Verkaufs zu verständigen.“
  * § 335 Abs 3 Satz 1: „Unterbleibt der Verkauf, so kann der betreibende Gläubiger innerhalb von drei Monaten nach Verständigung durch den Verwalter die Einleitung der Zwangsverwaltung oder Zwangsversteigerung beantragen.“
  * § 335 Abs 3 Satz 2: „Der Verwalter hat die Liegenschaft im Fall der Bestellung eines Zwangsverwalters diesem, sonst dem Verpflichteten zu übergeben und von deren Verwertung abzusehen.“
  * § 335 Abs 3 Satz 3: „Die bücherliche Anmerkung nach § 98 Abs. 1 oder § 137 Abs. 1 ersetzt die bücherliche Anmerkung nach Abs. 1 und erfolgt in deren Rang.“
  * § 335 Abs 4: „Unterlässt es der betreibende Gläubiger, die Einleitung der Zwangsverwaltung oder Zwangsversteigerung fristgerecht zu beantragen, so hat der Verwalter die Liegenschaft dem Verpflichteten zur freien Verfügung zu überlassen.“
  * § 335 Abs 5 Satz 1: „Die Anmerkung nach Abs. 1 ist im Grundbuch zu löschen“
  * § 335 Abs 5 Z 1: „auf Antrag des Käufers der Liegenschaft mit der bücherlichen Einverleibung dessen Eigentumsrechts,“
  * § 335 Abs 5 Z 2: „auf Antrag des Verpflichteten, wenn diesem die Liegenschaft vom Verwalter überlassen wurde,“
  * § 335 Abs 5 Z 3: „von Amts wegen bei Einstellung der Exekution.“
  * § 335 Abs 6: „Die Abs. 1 bis 5 gelten für Superädifikate sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 335 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Den Weg über den Verwalter, dem die Liegenschaft übergeben wird, regelte vor der Gesamtreform 2021 § 328 Abs 1 und 2; die Treffer der Abfrage zu § 328 sind in `Vermoegensrecht326` eingeordnet, OGH RS0120626 auch in `Versteigerung133` (§ 135a). Rechtssätze im Wortlaut:
* § 335, OGH **RS0125148** (`ECLI:AT:OGH0002:2009:RS0125148`, 6Ob78/09b; 6Ob252/09s; 6Ob251/09v; 3Ob82/20k; 2020-09-02): »Im Einbringungsverfahren kann nach der Rechtsprechung des Verwaltungsgerichtshofs die Berechtigung der Zwangsstrafe nicht geprüft werden, sodass zur Vermeidung unerträglicher Rechtsschutzlücken eine Befugnis des Firmenbuchgerichts anzunehmen ist, von der Einbringung einer verhängten Zwangsstrafe abzusehen.« Einordnung: Betrifft die Einbringung einer Zwangsstrafe des Firmenbuchgerichts, nicht § 335 EO: nicht modelliert.

## Spannungen

### Rang mehrerer Gläubiger bei der Verwertung der übergebenen Liegenschaft
**Art:** Novelle

**Wortlaut:** § 335 Abs 3 Satz 3 EO (`NOR40233855`): „Die bücherliche Anmerkung nach § 98 Abs. 1 oder § 137 Abs. 1 ersetzt die bücherliche Anmerkung nach Abs. 1 und erfolgt in deren Rang.“

**Rechtsprechung:** OGH RS0004306, 8Ob128/02k, 2002-08-08 (zu § 328 der Fassung vor der Gesamtreform 2021, Treffer der Abfrage zu § 328): »Die Rangordnung, in der mehrere betreibende Parteien, denen die Exekution auf einen Anspruch auf Herausgabe und Leistung einer körperlichen unbeweglichen Sache nach § 328 EO bewilligt ist, bei der Verteilung des im Zuge der Verwertung des Anspruches durch die Zwangsversteigerung der unbeweglichen Sache erzielten Meistbots zum Zug kommen, richtet sich nicht nach dem Zeitpunkt der Anmerkung der Einleitung des Versteigerungsverfahrens im Grundbuch, sondern nach dem Zeitpunkt der Anspruchspfändung.«

**Modell:** Nach der geltenden Fassung erfolgt die Anmerkung der Zwangsverwaltung oder Zwangsversteigerung im Rang der Anmerkung nach Abs 1 (`rang335`, `mitRang97`, `mitRang133`, `rang335_beispiele`). Der Rechtssatz betrifft den früheren Wortlaut ohne Anmerkung nach Abs 1 und ist keine gleichrangige Sicht; die Verteilung des Erlöses zwischen mehreren Gläubigern ist nicht modelliert.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚ab dem außerbücherlichen Eigentumserwerb … oder ab der Übernahme‘ (Abs 2 Satz 1):** sind beide eingetreten, ab dem früheren oder ab dem späteren. `LesartBeginn335`; `verkauf335` und `verstaendigung335` geben offen, wo die Lesarten abweichen (`beginn335_beispiele`).
* **Ende der drei Monate an einem freien Tag (Abs 2 Satz 1, Abs 3 Satz 1):** sagt der Text nicht selbst. Der Antrag des Gläubigers (Abs 3) ist eine Prozesshandlung: § 126 Abs 2 ZPO gilt über § 78 Abs 1 EO (`Fristart78.ende78`, `antrag335_samstag`). Beim Verkauf durch den Verwalter (Abs 2) bleibt der offene Rahmen über `Bewilligung7.rahmen7` (`verkauf335_feiertag`).
* **Verkauf nach dem Ende der Frist (Abs 2 Satz 1 mit Abs 3 Satz 2):** Abs 2 nennt nur die Befugnis ‚binnen drei Monaten‘; nach dem Ende ist der Verkauf unterblieben und der Verwalter hat ‚von deren Verwertung abzusehen‘: `verkaufNach335` gibt ‚ausgeschlossen‘ (**Folgerung**).
* **Antrag auf Zwangsverwaltung, solange kein Zwangsverwalter bestellt ist (Abs 3 Satz 2):** ob ‚sonst dem Verpflichteten‘ auch diesen Fall meint, sagt der Text nicht: `uebergabe335` gibt offen.
* **Zwangsverwalter bestellt ohne fristgerechten Antrag des Gläubigers (Abs 3 Satz 2 gegen Abs 4):** Abs 3 Satz 2 ordnet die Übergabe an den Zwangsverwalter an, Abs 4 die Überlassung an den Verpflichteten; `uebergabe335` gibt für beide offen (`uebergabe335_beispiele`).
* **Anspruch auf Einverleibung eines Liegenschaftsanteils oder Baurechts:** ob ‚Liegenschaft‘ ihn meint, sagt § 335 nicht; `liegenschaft335` gibt offen. Das Superädifikat nennt Abs 6 selbst.
* **Käufer an Stelle des Erstehers (Abs 1 Satz 2 mit § 138 Abs 2):** sinngemäß, `gegenueber335`.

## Befunde

* **Fristen und Folgen (`verkauf335_feiertag`, `antrag335_samstag`, `uebergabe335_beispiele`):** Die Befugnis zum Verkauf, die Pflicht zur Verständigung, der Antrag des Gläubigers, die Übergabe und die Überlassung lesen die beiden Fristen; Ende des Verkaufs am Feiertag 8. 12. 2026 mit offenem Rahmen, Ende des Antrags am Samstag 5. 12. 2026, verschoben auf Montag, 7. 12.
* **Beide Fristen (`antragsfrist335_spaetestes_verkaufsende`):** Für alle Kalender und Tage endet die Antragsfrist am spätesten Ende der Verkaufsfrist, wenn beide am selben Tag beginnen; nur bei der Verkaufsfrist bleibt ein Ende an einem freien Tag offen.
* **Abs 3 Satz 2 und Abs 4 (`uebergabe335_nie_zwei`):** In allen geprüften Fällen (beide Antragsarten, mit und ohne Zwangsverwalter, Anträge innerhalb, am verschobenen Ende und nach der Frist, ohne Antrag, an drei Tagen) besteht höchstens eine Übergabe.
* **Abs 3 Satz 2 und Abs 4 (`uebergabe335_zwangsverwalter`):** Für alle Eingaben: ist ein Zwangsverwalter bestellt, steht nie fest, dass die Liegenschaft dem Verpflichteten zu überlassen ist.
* **Abs 3 Satz 3 mit § 98 Abs 2 und § 138 (`rang335_beispiele`):** Im Rang der Anmerkung nach Abs 1 wirkt die Zwangsverwaltung oder Zwangsversteigerung gegen einen Erwerber, der zwischen beiden Anmerkungen eingelangt ist; ohne Abs 3 Satz 3 nicht.
* **Abs 1 mit § 98 Abs 4 und § 135a (`anmerkung335_eigentum`):** Ist die Exekutionsbewilligung angemerkt, steht die fehlende Eintragung des Verpflichteten weder der Zwangsverwaltung noch der Zwangsversteigerung entgegen.
* **Abs 4 und Abs 5 Z 2 (`loeschung335_nach4`):** Für alle Eingaben: wer nach Abs 4 überlassen musste und überlassen hat, dessen Anmerkung ist auf Antrag des Verpflichteten zu löschen.
* **Jede Rolle entscheidet:** Verwalter (Antrag auf Anmerkung, `anmerkung335_beispiele`), Gläubiger (Antrag nach Abs 3, `antrag335_samstag`), Käufer und Verpflichteter (Löschung, `loeschung335_beispiele`), Zwangsverwalter (Übergabe, `uebergabe335_beispiele`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Befugnis oder Pflicht = ‚besteht‘; ‚auf Antrag‘ (Abs 1, Abs 5 Z 1 und 2) als notwendige Bedingung; ‚darf nicht unterschreiten‘ = ‚ausgeschlossen‘ darunter; Schweigen = ‚nicht geregelt‘.
* Tage als `KalenderTag`, Beträge in Cent, Zeitpunkte des Einlangens im Grundbuch als Zahlen (kleiner ist früher, wie `GBG.Rangordnung`). Erwerb, Übernahme, Zustellung, Abschluss, Verständigung, Antrag, Bestellung, Einverleibung, Überlassung und Einstellung sind Tatsachen; ordentliche Verwaltung ist eine Wertung.
* Die drei Monate beginnen mit dem Tag des Ereignisses und enden am Tag gleicher Zahl (`Grundlagen.Datum.plusMonate`, Klemmregel am Monatsende).
* Gesetzliche Feiertage nach dem Kalender (`Grundlagen.Fristende.anerkannterFeiertag`).

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf nach dem Review (vor der Umstellung auf `Fristart78`): 139 Mutanten, 97 gültig, 89 getötet, 8 überlebt, 42 ungültig. Damals überlebte auch der Tausch der beiden Fristfunktionen; seit der Umstellung wird er getötet. Gleichwertige Überlebende:
* `≤` statt `<` in `uebernahme335`, `ausloeser335` (zweimal) und `beginn335`: bei gleicher Tageszahl derselbe Tag.
* Tausch der Argumente von `Wertung.und` in `verstaendigungNach335` und `uebergabe335`: symmetrisch.

Ohne gültigen Mutanten des Werkzeugs: `einleitung335`, `wirkung335`, `vorrang335`, `rang335`. Handmutanten (Kopien unter `~/scratch/eo/tmp-A18/hm`): `einleitung335` ohne Anmerkung, `wirkung335` ohne `liegenschaft335`, `vorrang335` mit dem Baurecht, `rang335` mit dem eigenen Rang: alle vier getötet.

## Nicht modelliert

* Der Schätzwert selbst und wie er ermittelt wird (Abs 2 Satz 2: Eingabe in Cent), Form und Inhalt des Kaufvertrags.
* Die Verteilung des Erlöses zwischen mehreren Gläubigern und die Eintragung des Eigentums des Verpflichteten im Einzelnen.
* Die Anmerkung beim Superädifikat im Einzelnen (Abs 6 ‚sinngemäß‘: das Modell rechnet wie bei der Liegenschaft).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 335 EO, OGH RS0004306 | `verkauf335_feiertag`, `beginn335_beispiele`, `uebergabe335_beispiele`, `uebergabe335_nie_zwei`, `rang335_beispiele`, `loeschung335_nach4`

namespace AustrianLawLean.EO.Freihandverkauf335

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 Einleitung97)
open AustrianLawLean.EO.Versteigerung133 (Einleitung133 Gegenueber138 Person138)

/-! ## Gegenstand, Personen und Ereignisse -/

/-- **§ 335 Abs 6:** Der Ausgang einer Bestimmung der Abs 1 bis 5, die die Liegenschaft nennt, für den Gegenstand. Bei der Liegenschaft und beim Superädifikat (‚gelten für Superädifikate sinngemäß‘) der Ausgang selbst. Ob ‚Liegenschaft‘ auch den Anspruch auf Einverleibung eines Liegenschaftsanteils oder eines Baurechts meint, sagt der Text nicht: dort `offen`, außer die Bestimmung sagt auch bei der Liegenschaft nichts.
    * @key p335/abs6 -/
def liegenschaft335 (g : Gegenstand97) (x : Ausgang) : Ausgang :=
  match g with
  | .liegenschaft => x
  | .superaedifikat => x
  | _ => if x = .nichtGeregelt then .nichtGeregelt else .offen

/-- Wer in § 335 handelt oder etwas beantragt. -/
inductive Person335 where
  /-- Der Verwalter (§ 327 Abs 1 Satz 2). -/
  | verwalter
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der Käufer der Liegenschaft. -/
  | kaeufer
  /-- Ein anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Tage, an denen der Verpflichtete außerbücherlich Eigentum erwarb und an denen der Verwalter die Liegenschaft und die für die Einverleibung des Eigentumsrechts des Verpflichteten erforderlichen Urkunden übernahm (noch nicht: `none`). Tatsachen. -/
structure Ereignis335 where
  /-- Der außerbücherliche Eigentumserwerb des Verpflichteten. -/
  erwerb : Option KalenderTag
  /-- Die Übernahme der Liegenschaft durch den Verwalter. -/
  liegenschaft : Option KalenderTag
  /-- Die Übernahme der Urkunden durch den Verwalter. -/
  urkunden : Option KalenderTag
  deriving DecidableEq, Repr

/-- Der Tag der Übernahme der Liegenschaft ‚sowie‘ der Urkunden: der spätere der beiden; fehlt eine, `none`.
    * @key p335/abs1/satz1 -/
def uebernahme335 (e : Ereignis335) : Option KalenderTag :=
  match e.liegenschaft, e.urkunden with
  | some l, some u => if l.val.toTag < u.val.toTag then some u else some l
  | _, _ => none

/-- Ab welchem Ereignis die drei Monate laufen, wenn beide eingetreten sind (§ 335 Abs 2 Satz 1: ‚ab dem außerbücherlichen Eigentumserwerb … oder ab der Übernahme‘; Wortlautfrage, keine Voreinstellung). -/
inductive LesartBeginn335 where
  /-- Ab dem früheren Ereignis. -/
  | frueheres
  /-- Ab dem späteren Ereignis. -/
  | spaeteres
  deriving DecidableEq, Repr

/-- Das maßgebende Ereignis: Erwerb oder Übernahme (`uebernahme335`); sind beide eingetreten, nach der Lesart das frühere oder das spätere; keines: `none`.
    * @key p335/abs2/satz1 -/
def ausloeser335 (l : LesartBeginn335) (e : Ereignis335) : Option KalenderTag :=
  match e.erwerb, uebernahme335 e with
  | some a, some b =>
    let frueh := if a.val.toTag < b.val.toTag then a else b
    let spaet := if a.val.toTag < b.val.toTag then b else a
    match l with
    | .frueheres => some frueh
    | .spaeteres => some spaet
  | some a, none => some a
  | none, b => b

/-- Ist eines der Ereignisse des Abs 1 bis zu einem Tag eingetreten (außerbücherlich Eigentum erworben, oder Liegenschaft und Urkunden übergeben)?
    * @key p335/abs1/satz1 -/
def eingetreten335 (e : Ereignis335) (tag : KalenderTag) : Bool :=
  match ausloeser335 .frueheres e with
  | some t => decide (t.val.toTag ≤ tag.val.toTag)
  | none => false

/-! ## Anmerkung (§ 335 Abs 1) -/

/-- **§ 335 Abs 1 Satz 1:** Hat das Exekutionsgericht an einem Tag die Anmerkung der Exekutionsbewilligung im Grundbuch zu veranlassen? Erfasst das gepfändete Recht den Anspruch auf Einverleibung des Eigentumsrechts an einer Liegenschaft (Tatsache): ‚auf Antrag des Verwalters‘ ist notwendige Bedingung (ohne seinen Antrag `ausgeschlossen`); mit ihm, ‚sobald‘ ein Ereignis eingetreten ist (`eingetreten335`), `besteht`, vorher ‚nicht geregelt‘. Ohne einen solchen Anspruch sagt Abs 1 nichts. Für den Gegenstand über `liegenschaft335`.
    * @key p335/abs1/satz1 -/
def anmerkung335 (g : Gegenstand97) (erfasst : Bool) (antragsteller : Option Person335) (e : Ereignis335) (tag : KalenderTag) : Ausgang :=
  liegenschaft335 g (
    if !erfasst then .nichtGeregelt
    else if antragsteller ≠ some .verwalter then .ausgeschlossen
    else if eingetreten335 e tag then .besteht
    else .nichtGeregelt)

/-- Was die Anmerkung angeben soll (§ 335 Abs 1 Satz 1). -/
inductive Angabe335 where
  /-- Die Person des Verwalters. -/
  | verwalter
  /-- Die betriebene Forderung. -/
  | forderung
  deriving DecidableEq, Repr

/-- **§ 335 Abs 1 Satz 1:** Die fehlenden Angaben der Anmerkung (Tatsachen je Angabe). Eine Rechtsfolge fehlender Angaben nennt Abs 1 nicht.
    * @key p335/abs1/satz1 -/
def fehlend335 (verwalterAngegeben forderungAngegeben : Bool) : List Angabe335 :=
  (if verwalterAngegeben then [] else [.verwalter]) ++ (if forderungAngegeben then [] else [.forderung])

/-- Die Anmerkung nach § 335 Abs 1 als Einleitung im Sinn des § 138 (sinngemäß, Abs 1 Satz 2): Liegenschaft (beim Superädifikat nach Abs 6 ebenso), Tag der Bewilligung und Zeitpunkt der Anmerkung (keine: `none`). Den Gegenstand selbst liest `liegenschaft335`.
    * @key p335/abs1/satz2 -/
def einleitung335 (bewilligung : KalenderTag) (anmerkung : Option Nat) : Einleitung133 :=
  ⟨.liegenschaft, bewilligung, none, anmerkung⟩

/-- **§ 335 Abs 1 Satz 2 mit § 138 Abs 1 Satz 1:** Kann die Verwertung durch den Verwalter gegen den Erwerber durchgeführt werden? Sinngemäß wie die Versteigerung nach § 138 (`Versteigerung133.wirkung138`, ohne Pfandrecht nach § 135): gegen jeden späteren Erwerber `besteht`. Für den Gegenstand über `liegenschaft335`.
    * @key p335/abs1/satz2 -/
def wirkung335 (g : Gegenstand97) (bewilligung : KalenderTag) (anmerkung : Option Nat) (rangordnung : Option GBG.Rangordnung.Anmerkung)
    (erwerbEingelangt : Nat) : Ausgang :=
  liegenschaft335 g (Versteigerung133.wirkung138 (einleitung335 bewilligung anmerkung) rangordnung erwerbEingelangt none)

/-- **§ 335 Abs 1 Satz 2 mit § 138 Abs 1 Satz 1, zweite Folge:** Geht der betreibende Gläubiger aus dem Erlös der Person vor? Sinngemäß über `Versteigerung133.vorrang138` mit dem Zeitpunkt der Anmerkung nach Abs 1 (statt der Versteigerung: der Verkauf). Für den Gegenstand über `liegenschaft335`.
    * @key p335/abs1/satz2 -/
def vorrang335 (g : Gegenstand97) (anmerkung : Option Nat) (p : Person138) (anderer : Nat) : Ausgang :=
  liegenschaft335 g (Versteigerung133.vorrang138 .liegenschaft anmerkung p anderer)

/-- Wem gegenüber eine Rechtshandlung des Verpflichteten unwirksam sein könnte (§ 335 Abs 1 Satz 2 mit § 138 Abs 2). -/
inductive Gegenueber335 where
  /-- Den Gläubigern. -/
  | glaeubiger
  /-- Dem Käufer (sinngemäß an Stelle des Erstehers). -/
  | kaeufer
  /-- Einem anderen. -/
  | anderer
  deriving DecidableEq, Repr

/-- Die Person des § 138 Abs 2 sinngemäß: der Käufer an Stelle des Erstehers.
    * @key p335/abs1/satz2 -/
def gegenueber335 : Gegenueber335 → Gegenueber138
  | .glaeubiger => .glaeubiger
  | .kaeufer => .ersteher
  | .anderer => .anderer

/-- **§ 335 Abs 1 Satz 2 mit § 138 Abs 2:** Ist die Rechtshandlung des Verpflichteten der Person gegenüber unwirksam? Sinngemäß über `Versteigerung133.unwirksam138` (der Käufer an Stelle des Erstehers, `gegenueber335`). Für den Gegenstand über `liegenschaft335`.
    * @key p335/abs1/satz2 -/
def unwirksam335 (g : Gegenstand97) (bewilligung : KalenderTag) (anmerkung : Option Nat) (handlung : Nat) (p : Gegenueber335)
    (betrifft : Bool) (ordentlicheVerwaltung : Wertung) (eingestellt : Bool) : Ausgang :=
  liegenschaft335 g (Versteigerung133.unwirksam138 (einleitung335 bewilligung anmerkung) handlung (gegenueber335 p) betrifft
    ordentlicheVerwaltung eingestellt)

/-! ## Verkauf binnen drei Monaten (§ 335 Abs 2) -/

/-- **§ 335 Abs 2 Satz 1 (Beginn, eine Lesart):** Der Beginn der drei Monate: das maßgebende Ereignis (`ausloeser335`), aber ‚nicht vor der Zustellung der Exekutionsbewilligung an den Verwalter‘; fehlt das eine oder das andere, beginnt die Frist nicht (`none`).
    * @key p335/abs2/satz1 -/
def beginn335 (l : LesartBeginn335) (e : Ereignis335) (zustellung : Option KalenderTag) : Option KalenderTag :=
  match ausloeser335 l e, zustellung with
  | some a, some z => if a.val.toTag < z.val.toTag then some z else some a
  | _, _ => none

/-- **§ 335 Abs 2 Satz 1 (Ende):** Drei Monate ab dem Beginn (`Datum.plusMonate`, Klemmregel am Monatsende); ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht (offener Rahmen zwischen keiner Verschiebung und § 126 ZPO, `Bewilligung7.rahmen7`).
    * @key p335/abs2/satz1 -/
def verkaufsfristEnde335 (k : Fristkalender) (beginn : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate beginn.val 3).toTag

/-- Ist der Kaufvertrag am Tag des Abschlusses innerhalb der Frist geschlossen (eine Lesart)? Vor dem Beginn oder ohne Beginn `nein`; sonst nach dem Ende (`verkaufsfristEnde335`).
    * @key p335/abs2/satz1 -/
def innerhalb335 (l : LesartBeginn335) (k : Fristkalender) (e : Ereignis335) (zustellung : Option KalenderTag) (abschluss : KalenderTag) : Wertung :=
  match beginn335 l e zustellung with
  | none => .nein
  | some b => if abschluss.val.toTag < b.val.toTag then .nein else (verkaufsfristEnde335 k b).rechtzeitig abschluss.val.toTag

/-- **§ 335 Abs 2 Satz 2:** Darf die Liegenschaft zu diesem Kaufpreis verkauft werden? Unterschreitet der Kaufpreis den Schätzwert (Beträge in Cent): `ausgeschlossen`; sonst sagt Satz 2 nichts.
    * @key p335/abs2/satz2 -/
def kaufpreis335 (kaufpreis schaetzwert : Nat) : Ausgang :=
  ausschlussWenn (Wertung.ofBool (kaufpreis < schaetzwert))

/-- **§ 335 Abs 2 Satz 1 und 2 mit Abs 3 Satz 2 (eine Lesart):** Ist der Verwalter am Tag des Abschlusses zum Verkauf zu diesem Preis berechtigt? Unterschreitet der Kaufpreis den Schätzwert: `ausgeschlossen`. Sonst nach der Frist: innerhalb `besteht`; nach ihrem Ende `ausgeschlossen` (der Verkauf ist unterblieben, der Verwalter hat ‚von deren Verwertung abzusehen‘, Abs 3 Satz 2); im offenen Rahmen `offen`. Vor dem Beginn (Ereignis oder Zustellung fehlt noch) sagt Abs 2 nichts.
    * @key p335/abs2/satz1
    * @key p335/abs3/satz2 -/
def verkaufNach335 (l : LesartBeginn335) (k : Fristkalender) (e : Ereignis335) (zustellung : Option KalenderTag) (abschluss : KalenderTag)
    (kaufpreis schaetzwert : Nat) : Ausgang :=
  if kaufpreis335 kaufpreis schaetzwert = .ausgeschlossen then .ausgeschlossen
  else match beginn335 l e zustellung with
    | none => .nichtGeregelt
    | some b =>
      if abschluss.val.toTag < b.val.toTag then .nichtGeregelt
      else match innerhalb335 l k e zustellung abschluss with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen

/-- **§ 335 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p335/abs2/satz1 -/
def verkauf335 (k : Fristkalender) (e : Ereignis335) (zustellung : Option KalenderTag) (abschluss : KalenderTag)
    (kaufpreis schaetzwert : Nat) : Ausgang :=
  beide5b (verkaufNach335 .frueheres k e zustellung abschluss kaufpreis schaetzwert)
    (verkaufNach335 .spaeteres k e zustellung abschluss kaufpreis schaetzwert)

/-- **§ 335 Abs 2 Satz 3 (eine Lesart):** Hat der Verwalter den betreibenden Gläubiger an einem Tag vom Unterbleiben des Verkaufs zu verständigen? Ist die Frist an diesem Tag abgelaufen (nach `verkaufsfristEnde335`; im offenen Rahmen `offen`) und kein Kaufvertrag innerhalb der Frist geschlossen (`innerhalb335`, Tag des Abschlusses, keiner: `none`): `besteht`. Ohne Beginn der Frist sagt Satz 3 nichts.
    * @key p335/abs2/satz3 -/
def verstaendigungNach335 (l : LesartBeginn335) (k : Fristkalender) (e : Ereignis335) (zustellung : Option KalenderTag)
    (abschluss : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match beginn335 l e zustellung with
  | none => .nichtGeregelt
  | some b =>
    let abgelaufen := Wertung.nicht ((verkaufsfristEnde335 k b).rechtzeitig tag.val.toTag)
    let verkauft : Wertung := match abschluss with
      | none => .nein
      | some a => innerhalb335 l k e zustellung a
    folgeWenn (Wertung.und abgelaufen (Wertung.nicht verkauft))

/-- **§ 335 Abs 2 Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p335/abs2/satz3 -/
def verstaendigung335 (k : Fristkalender) (e : Ereignis335) (zustellung abschluss : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  beide5b (verstaendigungNach335 .frueheres k e zustellung abschluss tag)
    (verstaendigungNach335 .spaeteres k e zustellung abschluss tag)

/-! ## Unterbleiben des Verkaufs (§ 335 Abs 3 und 4) -/

/-- Was der betreibende Gläubiger beantragt (§ 335 Abs 3 Satz 1). -/
inductive Antrag335 where
  /-- Die Einleitung der Zwangsverwaltung. -/
  | zwangsverwaltung
  /-- Die Einleitung der Zwangsversteigerung. -/
  | zwangsversteigerung
  /-- Etwas anderes. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 335 Abs 3 Satz 1 (Ende):** Drei Monate nach der Verständigung durch den Verwalter (`Datum.plusMonate`); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (Prozesshandlung, `Fristart78.ende78`).
    * @key p335/abs3/satz1 -/
def antragsfristEnde335 (k : Fristkalender) (verstaendigung : KalenderTag) : Ende :=
  Fristart78.ende78 .verfahren k (Datum.plusMonate verstaendigung.val 3).toTag

/-- Ist der Antrag fristgerecht (§ 335 Abs 3 Satz 1, Abs 4)? Ein Antrag auf Zwangsverwaltung oder Zwangsversteigerung (Art und Tag, keiner: `none`) nach der Verständigung (keine: `nein`) und bis zum Ende (`antragsfristEnde335`); vor der Verständigung oder ein anderer Antrag: `nein`.
    * @key p335/abs3/satz1
    * @key p335/abs4 -/
def fristgerecht335 (k : Fristkalender) (verstaendigung : Option KalenderTag) (antrag : Option (Antrag335 × KalenderTag)) : Wertung :=
  match verstaendigung, antrag with
  | some v, some (a, t) =>
    if a = .sonstiger || t.val.toTag < v.val.toTag then .nein
    else (antragsfristEnde335 k v).rechtzeitig t.val.toTag
  | _, _ => .nein

/-- **§ 335 Abs 3 Satz 1:** Kann die Person die Einleitung der Zwangsverwaltung oder Zwangsversteigerung beantragen (am Tag des Antrags)? Der betreibende Gläubiger, wenn der Verkauf unterblieben ist und er verständigt wurde, innerhalb der drei Monate (`fristgerecht335`): `besteht`; nach dem Ende sagt Satz 1 nichts (die Folge regelt Abs 4). Andere Personen und ohne Verständigung: ‚nicht geregelt‘.
    * @key p335/abs3/satz1 -/
def antrag335 (p : Person335) (k : Fristkalender) (verstaendigung : Option KalenderTag) (a : Antrag335) (tag : KalenderTag) : Ausgang :=
  if p ≠ .glaeubiger || verstaendigung = none then .nichtGeregelt
  else folgeWenn (fristgerecht335 k verstaendigung (some (a, tag)))

/-- Was der Verwalter mit der Liegenschaft zu tun haben könnte (§ 335 Abs 3 Satz 2, Abs 4). -/
inductive Uebergabe335 where
  /-- Sie dem Zwangsverwalter übergeben (Abs 3 Satz 2). -/
  | anZwangsverwalter
  /-- Sie dem Verpflichteten übergeben (Abs 3 Satz 2, ‚sonst‘). -/
  | anVerpflichteten
  /-- Sie dem Verpflichteten zur freien Verfügung überlassen (Abs 4). -/
  | freieVerfuegung
  deriving DecidableEq, Repr

/-- **§ 335 Abs 3 Satz 2 und Abs 4:** Hat der Verwalter an einem Tag die Liegenschaft so zu übergeben oder zu überlassen? Nach der Verständigung (keine: ‚nicht geregelt‘):
    * Ein Zwangsverwalter bestellt (Tatsache) und fristgerechter Antrag (`fristgerecht335`): dem Zwangsverwalter besteht. Ist er ohne fristgerechten Antrag des Gläubigers bestellt (oder das offen), treffen Abs 3 Satz 2 (‚im Fall der Bestellung eines Zwangsverwalters diesem‘) und Abs 4 (dem Verpflichteten zur freien Verfügung) zusammen; welcher Satz vorgeht, sagt der Text nicht: beide offen, nie besteht die freie Verfügung.
    * Fristgerechter Antrag auf Zwangsversteigerung: ‚sonst dem Verpflichteten‘ `besteht`. Bei einem Antrag auf Zwangsverwaltung, solange kein Zwangsverwalter bestellt ist, sagt der Text nicht, ob ‚sonst‘ auch diesen Fall meint: `offen`.
    * Frist abgelaufen (nach `antragsfristEnde335`) ohne fristgerechten Antrag und ohne Zwangsverwalter: zur freien Verfügung besteht (Abs 4).
    Sonst sagen die Sätze nichts.
    * @key p335/abs3/satz2
    * @key p335/abs4 -/
def uebergabe335 (k : Fristkalender) (verstaendigung : Option KalenderTag) (antrag : Option (Antrag335 × KalenderTag))
    (zwangsverwalterBestellt : Bool) (tag : KalenderTag) (u : Uebergabe335) : Ausgang :=
  match verstaendigung with
  | none => .nichtGeregelt
  | some v =>
    let fg := fristgerecht335 k verstaendigung antrag
    let art : Option Antrag335 := antrag.map Prod.fst
    match u with
    | .anZwangsverwalter =>
      if !zwangsverwalterBestellt then .nichtGeregelt
      else if fg = .ja then .besteht else .offen
    | .anVerpflichteten =>
      if zwangsverwalterBestellt then .nichtGeregelt
      else if art = some .zwangsversteigerung then folgeWenn fg
      else if art = some .zwangsverwaltung then (if fg = .nein then .nichtGeregelt else .offen)
      else .nichtGeregelt
    | .freieVerfuegung =>
      let abgelaufen := Wertung.nicht ((antragsfristEnde335 k v).rechtzeitig tag.val.toTag)
      let frei := folgeWenn (Wertung.und abgelaufen (Wertung.nicht fg))
      if zwangsverwalterBestellt && frei = .besteht then .offen else frei

/-- **§ 335 Abs 3 Satz 3 (Rang):** In welchem Rang erfolgt die Anmerkung nach § 98 Abs 1 oder § 137 Abs 1 (im Zeitpunkt ihres Einlangens)? Gibt es eine Anmerkung nach Abs 1 (ihr Rang, keine: `none`), in deren Rang; sonst in ihrem eigenen.
    * @key p335/abs3/satz3 -/
def rang335 (anmerkung335 : Option Nat) (eingelangt : Nat) : Nat :=
  match anmerkung335 with
  | some r => r
  | none => eingelangt

/-- **§ 335 Abs 3 Satz 3 mit § 98 Abs 1:** Die Einleitung der Zwangsverwaltung mit dem Rang der Anmerkung nach Abs 1 (`rang335`); ohne Anmerkung der Zwangsverwaltung unverändert. So rechnet `Zwangsverwaltung97.wirkung98` im Rang der Anmerkung nach Abs 1.
    * @key p335/abs3/satz3 -/
def mitRang97 (e : Einleitung97) (anmerkung335 : Option Nat) : Einleitung97 :=
  match e.anmerkung with
  | some n => { e with anmerkung := some (rang335 anmerkung335 n) }
  | none => e

/-- **§ 335 Abs 3 Satz 3 mit § 137 Abs 1:** Die Einleitung der Zwangsversteigerung mit dem Rang der Anmerkung nach Abs 1 (`rang335`); so rechnen `Versteigerung133.wirkung138` und `Versteigerung133.unwirksam138` in diesem Rang.
    * @key p335/abs3/satz3 -/
def mitRang133 (e : Einleitung133) (anmerkung335 : Option Nat) : Einleitung133 :=
  match e.anmerkung with
  | some n => { e with anmerkung := some (rang335 anmerkung335 n) }
  | none => e

/-- **§ 335 Abs 3 Satz 3:** Ersetzt die Anmerkung nach § 98 Abs 1 oder § 137 Abs 1 die Anmerkung nach Abs 1? Gibt es beide (Tatsachen): `besteht`; sonst sagt Satz 3 nichts.
    * @key p335/abs3/satz3 -/
def ersetzt335 (angemerkt335 angemerktNeu : Bool) : Ausgang :=
  if angemerkt335 && angemerktNeu then .besteht else .nichtGeregelt

/-! ## Löschung (§ 335 Abs 5) -/

/-- **§ 335 Abs 5 Satz 1 und Z 1 bis 3:** Ist die Anmerkung nach Abs 1 im Grundbuch zu löschen? Von Amts wegen bei Einstellung der Exekution (Z 3): `besteht`. Ist das Eigentumsrecht des Käufers einverleibt (Z 1) oder die Liegenschaft dem Verpflichteten überlassen (Z 2, Tatsachen): ‚auf Antrag‘ des Käufers oder des Verpflichteten ist notwendige Bedingung; mit dem Antrag dieser Person `besteht`, ohne ihn `ausgeschlossen`. Sonst sagt Abs 5 nichts. Für den Gegenstand über `liegenschaft335`.
    * @key p335/abs5/satz1
    * @key p335/abs5/z1
    * @key p335/abs5/z2
    * @key p335/abs5/z3 -/
def loeschung335 (g : Gegenstand97) (antragsteller : Option Person335) (einverleibt ueberlassen eingestellt : Bool) : Ausgang :=
  liegenschaft335 g (
    if eingestellt then .besteht
    else if einverleibt && antragsteller = some .kaeufer then .besteht
    else if ueberlassen && antragsteller = some .verpflichteter then .besteht
    else if einverleibt || ueberlassen then .ausgeschlossen
    else .nichtGeregelt)

/-! ## Sätze -/

/-- Ein Verpflichteter, der am 1. 6. 2026 außerbücherlich Eigentum erwarb; Liegenschaft und Urkunden übernahm der Verwalter am 1. 7. 2026. -/
def beispielEreignis335 : Ereignis335 := ⟨some (kt 2026 6 1), some (kt 2026 7 1), some (kt 2026 6 20)⟩

/-- Nur die Übernahme am 8. 9. 2026 (Liegenschaft am 8. 9., Urkunden am 1. 9.). -/
def beispielUebernahme335 : Ereignis335 := ⟨none, some (kt 2026 9 8), some (kt 2026 9 1)⟩

/-- **§ 335 Abs 1 Satz 1 (Verwalter entscheidet):** Antrag des Verwalters nach dem Ereignis: `besteht`, vor dem Ereignis ‚nicht geregelt‘; Antrag des Gläubigers oder kein Antrag: `ausgeschlossen`; ohne erfassten Anspruch ‚nicht geregelt‘; beim Superädifikat gleich, beim Anteil `offen`. Liegenschaft ohne Urkunden ist keine Übergabe; die Übernahme ist die spätere von Liegenschaft und Urkunden; der Erwerb allein genügt ab seinem Tag. -/
theorem anmerkung335_beispiele :
    anmerkung335 .liegenschaft true (some .verwalter) beispielUebernahme335 (kt 2026 9 8) = .besteht ∧
    anmerkung335 .liegenschaft true (some .verwalter) beispielUebernahme335 (kt 2026 9 7) = .nichtGeregelt ∧
    anmerkung335 .liegenschaft true (some .glaeubiger) beispielUebernahme335 (kt 2026 9 8) = .ausgeschlossen ∧
    anmerkung335 .liegenschaft true none beispielUebernahme335 (kt 2026 9 8) = .ausgeschlossen ∧
    anmerkung335 .liegenschaft false (some .verwalter) beispielUebernahme335 (kt 2026 9 8) = .nichtGeregelt ∧
    anmerkung335 .superaedifikat true (some .verwalter) beispielUebernahme335 (kt 2026 9 8) = .besteht ∧
    anmerkung335 (.anteil false) true (some .verwalter) beispielUebernahme335 (kt 2026 9 8) = .offen ∧
    anmerkung335 .baurecht false (some .verwalter) beispielUebernahme335 (kt 2026 9 8) = .nichtGeregelt ∧
    anmerkung335 .liegenschaft true (some .verwalter) ⟨none, some (kt 2026 9 8), none⟩ (kt 2026 12 1) = .nichtGeregelt ∧
    anmerkung335 .liegenschaft true (some .verwalter) beispielEreignis335 (kt 2026 6 1) = .besteht ∧
    anmerkung335 .liegenschaft true (some .verwalter) ⟨some (kt 2026 6 1), none, none⟩ (kt 2026 6 1) = .besteht ∧
    anmerkung335 .liegenschaft true (some .verwalter) ⟨some (kt 2026 6 1), none, none⟩ (kt 2026 5 31) = .nichtGeregelt ∧
    uebernahme335 ⟨none, some (kt 2026 9 1), some (kt 2026 9 8)⟩ = some (kt 2026 9 8) ∧
    uebernahme335 beispielUebernahme335 = some (kt 2026 9 8) ∧
    fehlend335 true true = [] ∧ fehlend335 false false = [.verwalter, .forderung] ∧
    fehlend335 true false = [.forderung] ∧ fehlend335 false true = [.verwalter] := by decide

/-- **§ 335 Abs 1 Satz 2 mit § 138:** Anmerkung im Zeitpunkt 5: gegen einen Erwerber, eingelangt im Zeitpunkt 7, durchsetzbar, gegen einen früheren (3) nicht; ohne Anmerkung nichts; beim Superädifikat gleich, beim Baurecht `offen`. Der Gläubiger geht dem später (7) bücherlich Berechtigten aus dem Erlös vor. Eine Rechtshandlung des Verpflichteten im Zeitpunkt 7 außerhalb der ordentlichen Verwaltung ist dem Käufer und den Gläubigern gegenüber unwirksam, anderen gegenüber sagt § 138 nichts; nach Einstellung (Rechtsprechung) weichen die Sichten ab. -/
theorem wirkung335_beispiele :
    wirkung335 .liegenschaft (kt 2026 9 1) (some 5) none 7 = .besteht ∧
    wirkung335 .liegenschaft (kt 2026 9 1) (some 5) none 3 = .nichtGeregelt ∧
    wirkung335 .liegenschaft (kt 2026 9 1) none none 7 = .nichtGeregelt ∧
    wirkung335 .superaedifikat (kt 2026 9 1) (some 5) none 7 = .besteht ∧
    wirkung335 .baurecht (kt 2026 9 1) (some 5) none 7 = .offen ∧
    vorrang335 .liegenschaft (some 5) .buecherlichesRecht 7 = .besteht ∧
    vorrang335 .liegenschaft (some 5) .buecherlichesRecht 3 = .nichtGeregelt ∧
    vorrang335 .liegenschaft (some 5) .sonstige 7 = .nichtGeregelt ∧
    unwirksam335 .liegenschaft (kt 2026 9 1) (some 5) 7 .kaeufer true .nein false = .besteht ∧
    unwirksam335 .liegenschaft (kt 2026 9 1) (some 5) 7 .glaeubiger true .nein false = .besteht ∧
    unwirksam335 .liegenschaft (kt 2026 9 1) (some 5) 7 .anderer true .nein false = .nichtGeregelt ∧
    unwirksam335 .liegenschaft (kt 2026 9 1) (some 5) 3 .kaeufer true .nein false = .nichtGeregelt ∧
    unwirksam335 .liegenschaft (kt 2026 9 1) (some 5) 7 .kaeufer true .nein true = .offen := by decide

/-- **§ 335 Abs 2, Ende an einem Feiertag:** Übernahme am 8. 9. 2026, Zustellung an den Verwalter am 2. 9.: die drei Monate enden rechnerisch am Feiertag 8. 12., nach § 126 ZPO am 9. 12. Verkauf am 8. 12. zum Schätzwert berechtigt, am 9. 12. `offen`, am 10. 12. `ausgeschlossen`; unter dem Schätzwert stets `ausgeschlossen`; vor der Übernahme ‚nicht geregelt‘, am Tag der Übernahme berechtigt; ohne Zustellung beginnt keine Frist. Verständigung: am 8. 12. ‚nicht geregelt‘, am 9. 12. `offen`, am 10. 12. `besteht`, nach einem Verkauf am 1. 12. nicht, ein Kaufvertrag vor dem Beginn der Frist zählt nicht. -/
theorem verkauf335_feiertag :
    verkauf335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (kt 2026 12 8) 100000 100000 = .besteht ∧
    verkauf335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (kt 2026 12 9) 100000 100000 = .offen ∧
    verkauf335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (kt 2026 12 10) 100000 100000 = .ausgeschlossen ∧
    verkauf335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (kt 2026 12 8) 99999 100000 = .ausgeschlossen ∧
    verkauf335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (kt 2026 9 7) 100000 100000 = .nichtGeregelt ∧
    verkauf335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (kt 2026 9 8) 100000 100000 = .besteht ∧
    innerhalb335 .frueheres argKalender beispielUebernahme335 none (kt 2026 10 1) = .nein ∧
    verstaendigung335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (some (kt 2026 9 1)) (kt 2026 12 10) = .besteht ∧
    verkauf335 argKalender beispielUebernahme335 none (kt 2026 10 1) 100000 100000 = .nichtGeregelt ∧
    verstaendigung335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) none (kt 2026 12 8) = .nichtGeregelt ∧
    verstaendigung335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) none (kt 2026 12 9) = .offen ∧
    verstaendigung335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) none (kt 2026 12 10) = .besteht ∧
    verstaendigung335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (some (kt 2026 12 1)) (kt 2026 12 10) = .nichtGeregelt ∧
    verstaendigung335 argKalender beispielUebernahme335 (some (kt 2026 9 2)) (some (kt 2026 12 9)) (kt 2026 12 10) = .offen ∧
    verstaendigung335 argKalender beispielUebernahme335 none none (kt 2027 1 10) = .nichtGeregelt := by decide +kernel

/-- **§ 335 Abs 2 Satz 1, Beginn:** Erwerb am 1. 6., Übernahme am 1. 7. 2026. Zustellung am 15. 5.: ab dem früheren Ereignis enden die drei Monate am 1. 9., ab dem späteren am 1. 10.; ein Verkauf am 15. 9. ist nach den Lesarten ausgeschlossen oder berechtigt, zusammen `offen`. Zustellung erst am 15. 8.: die Frist beginnt nicht vor ihr und endet rechnerisch am Sonntag, 15. 11., nach § 126 ZPO am Montag, 16. 11.; Verkauf am 13. 11. in beiden Lesarten berechtigt, am 16. 11. `offen`, am 17. 11. ausgeschlossen, am 14. 8. ‚nicht geregelt‘. -/
theorem beginn335_beispiele :
    beginn335 .frueheres beispielEreignis335 (some (kt 2026 5 15)) = some (kt 2026 6 1) ∧
    beginn335 .spaeteres beispielEreignis335 (some (kt 2026 5 15)) = some (kt 2026 7 1) ∧
    beginn335 .frueheres beispielEreignis335 (some (kt 2026 8 15)) = some (kt 2026 8 15) ∧
    beginn335 .frueheres beispielEreignis335 none = none ∧
    verkaufNach335 .frueheres argKalender beispielEreignis335 (some (kt 2026 5 15)) (kt 2026 9 15) 1 1 = .ausgeschlossen ∧
    verkaufNach335 .spaeteres argKalender beispielEreignis335 (some (kt 2026 5 15)) (kt 2026 9 15) 1 1 = .besteht ∧
    verkauf335 argKalender beispielEreignis335 (some (kt 2026 5 15)) (kt 2026 9 15) 1 1 = .offen ∧
    verkauf335 argKalender beispielEreignis335 (some (kt 2026 8 15)) (kt 2026 11 16) 1 1 = .offen ∧
    verkauf335 argKalender beispielEreignis335 (some (kt 2026 8 15)) (kt 2026 11 17) 1 1 = .ausgeschlossen ∧
    verkauf335 argKalender beispielEreignis335 (some (kt 2026 8 15)) (kt 2026 11 13) 1 1 = .besteht ∧
    verkauf335 argKalender beispielEreignis335 (some (kt 2026 8 15)) (kt 2026 8 14) 1 1 = .nichtGeregelt ∧
    verkaufNach335 .spaeteres argKalender beispielEreignis335 (some (kt 2026 5 15)) (kt 2026 6 15) 1 1 = .nichtGeregelt ∧
    verstaendigung335 argKalender beispielEreignis335 (some (kt 2026 5 15)) none (kt 2026 9 15) = .offen := by decide +kernel

/-- **§ 335 Abs 3 Satz 1, Ende an einem Samstag (Gläubiger entscheidet):** Verständigung am Samstag, 5. 9. 2026; die drei Monate enden rechnerisch am Samstag, 5. 12., nach § 126 ZPO am Montag, 7. 12. Antrag des Gläubigers am 5. und 7. 12. berechtigt, am 8. 12. sagt Satz 1 nichts; am Tag der Verständigung berechtigt, vor ihr nichts. Der Verwalter oder Verpflichtete kann nicht nach Satz 1 beantragen, ein anderer Antrag zählt nicht. -/
theorem antrag335_samstag :
    antrag335 .glaeubiger argKalender (some (kt 2026 9 5)) .zwangsversteigerung (kt 2026 12 5) = .besteht ∧
    antrag335 .glaeubiger argKalender (some (kt 2026 9 5)) .zwangsverwaltung (kt 2026 12 7) = .besteht ∧
    antrag335 .glaeubiger argKalender (some (kt 2026 9 5)) .zwangsverwaltung (kt 2026 12 8) = .nichtGeregelt ∧
    antrag335 .glaeubiger argKalender (some (kt 2026 9 5)) .zwangsverwaltung (kt 2026 9 4) = .nichtGeregelt ∧
    antrag335 .glaeubiger argKalender (some (kt 2026 9 5)) .zwangsverwaltung (kt 2026 9 5) = .besteht ∧
    antrag335 .glaeubiger argKalender none .zwangsverwaltung (kt 2026 10 1) = .nichtGeregelt ∧
    antrag335 .glaeubiger argKalender (some (kt 2026 9 5)) .sonstiger (kt 2026 10 1) = .nichtGeregelt ∧
    antrag335 .verwalter argKalender (some (kt 2026 9 5)) .zwangsverwaltung (kt 2026 10 1) = .nichtGeregelt ∧
    antrag335 .verpflichteter argKalender (some (kt 2026 9 5)) .zwangsverwaltung (kt 2026 10 1) = .nichtGeregelt := by
  decide +kernel

/-- **§ 335 Abs 3 Satz 1, Ende am Karfreitag:** Verständigung am 3. 1. 2026: die drei Monate enden rechnerisch am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem antragsfrist335_karfreitag :
    antragsfristEnde335 argKalender (kt 2026 1 3) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

/-- **§ 335 Abs 2 Satz 1 und Abs 3 Satz 1 (für alle Kalender und Tage):** Beide Fristen dauern drei Monate ab ihrem jeweiligen Beginn; das Ende der Antragsfrist (Prozesshandlung, § 126 Abs 2 ZPO) ist das späteste Ende der Verkaufsfrist. -/
theorem antragsfrist335_spaetestes_verkaufsende (k : Fristkalender) (t : KalenderTag) :
    (antragsfristEnde335 k t).spaet = (verkaufsfristEnde335 k t).spaet :=
  (congrArg Ende.spaet (Fristart78.ungeklaert_zwischen k (Datum.plusMonate t.val 3).toTag).2).symm

/-- Was § 335 Abs 3 Satz 2 und Abs 4 an einem Tag verlangen, für alle drei Arten. -/
def uebergaben335 (k : Fristkalender) (v : Option KalenderTag) (a : Option (Antrag335 × KalenderTag)) (z : Bool) (tag : KalenderTag) :
    List Ausgang :=
  [uebergabe335 k v a z tag .anZwangsverwalter, uebergabe335 k v a z tag .anVerpflichteten, uebergabe335 k v a z tag .freieVerfuegung]

/-- **§ 335 Abs 3 Satz 2 und Abs 4 (die Folgen lesen die Frist):** Verständigung am 5. 9. 2026. Ohne Antrag: bis 7. 12. nichts, ab 8. 12. dem Verpflichteten zur freien Verfügung zu überlassen. Antrag auf Zwangsverwaltung am 1. 10. und Zwangsverwalter bestellt: ihm zu übergeben, nicht dem Verpflichteten, nicht frei; noch nicht bestellt: an den Verpflichteten offen. Antrag auf Zwangsversteigerung: dem Verpflichteten zu übergeben (nicht frei). Antrag erst am 8. 12.: wie ohne Antrag (auch auf Zwangsverwaltung ohne Zwangsverwalter: nicht an den Verpflichteten); ist trotzdem ein Zwangsverwalter bestellt, sind die Übergabe an ihn und die freie Verfügung offen. Antrag am 7. 12. (verschobenes Ende): fristgerecht. -/
theorem uebergabe335_beispiele :
    uebergabe335 argKalender (some (kt 2026 9 5)) none false (kt 2026 12 7) .freieVerfuegung = .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) none false (kt 2026 12 8) .freieVerfuegung = .besteht ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) none false (kt 2026 12 4) .freieVerfuegung = .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 10 1)) true (kt 2026 12 8) .anZwangsverwalter =
      .besteht ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 10 1)) true (kt 2026 12 8) .anVerpflichteten =
      .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 10 1)) true (kt 2026 12 8) .freieVerfuegung =
      .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 10 1)) false (kt 2026 12 8) .anVerpflichteten =
      .offen ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 10 1)) false (kt 2026 12 8) .anZwangsverwalter =
      .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsversteigerung, kt 2026 10 1)) false (kt 2026 12 8) .anVerpflichteten =
      .besteht ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsversteigerung, kt 2026 10 1)) false (kt 2026 12 8) .freieVerfuegung =
      .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsversteigerung, kt 2026 12 7)) false (kt 2026 12 8) .anVerpflichteten =
      .besteht ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 12 8)) true (kt 2026 12 9) .freieVerfuegung =
      .offen ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 12 8)) true (kt 2026 12 9) .anZwangsverwalter =
      .offen ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 12 8)) false (kt 2026 12 9) .freieVerfuegung =
      .besteht ∧
    uebergaben335 argKalender (some (kt 2026 9 5)) none true (kt 2026 12 4) = [.offen, .nichtGeregelt, .nichtGeregelt] ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.sonstiger, kt 2026 10 1)) false (kt 2026 12 8) .anVerpflichteten =
      .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 12 8)) false (kt 2026 12 9) .anVerpflichteten =
      .nichtGeregelt ∧
    uebergabe335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 12 7)) false (kt 2026 12 9) .anVerpflichteten =
      .offen ∧
    uebergaben335 argKalender (some (kt 2026 9 5)) none false (kt 2026 12 8) = [.nichtGeregelt, .nichtGeregelt, .besteht] ∧
    uebergaben335 argKalender (some (kt 2026 9 5)) (some (.zwangsverwaltung, kt 2026 10 1)) true (kt 2026 12 8) =
      [.besteht, .nichtGeregelt, .nichtGeregelt] ∧
    uebergaben335 argKalender (some (kt 2026 9 5)) (some (.zwangsversteigerung, kt 2026 10 1)) false (kt 2026 12 8) =
      [.nichtGeregelt, .besteht, .nichtGeregelt] ∧
    uebergabe335 argKalender none none false (kt 2027 6 1) .freieVerfuegung = .nichtGeregelt := by decide +kernel

/-- **§ 335 Abs 3 Satz 2 und Abs 4 (nie zwei):** Für beide Antragsarten, mit und ohne Zwangsverwalter, für Anträge innerhalb, am verschobenen Ende und nach der Frist und ohne Antrag: höchstens eine Übergabe `besteht`. -/
theorem uebergabe335_nie_zwei :
    ∀ a ∈ [none, some (Antrag335.zwangsverwaltung, kt 2026 10 1), some (.zwangsversteigerung, kt 2026 10 1),
        some (.zwangsverwaltung, kt 2026 12 7), some (.zwangsversteigerung, kt 2026 12 7), some (.zwangsverwaltung, kt 2026 12 8)],
      ∀ z ∈ [true, false], ∀ t ∈ [kt 2026 12 4, kt 2026 12 7, kt 2026 12 8],
        ((uebergaben335 argKalender (some (kt 2026 9 5)) a z t).filter (· == .besteht)).length ≤ 1 := by decide +kernel

/-- **§ 335 Abs 3 Satz 2 und Abs 4 (für alle Eingaben):** Ist ein Zwangsverwalter bestellt, steht nie fest, dass die Liegenschaft dem Verpflichteten zu übergeben oder zur freien Verfügung zu überlassen ist. -/
theorem uebergabe335_zwangsverwalter (k : Fristkalender) (v : Option KalenderTag) (a : Option (Antrag335 × KalenderTag)) (t : KalenderTag) :
    uebergabe335 k v a true t .freieVerfuegung ≠ .besteht ∧ uebergabe335 k v a true t .anVerpflichteten = .nichtGeregelt := by
  cases v with
  | none => simp [uebergabe335]
  | some v =>
    refine ⟨?_, by simp [uebergabe335]⟩
    simp only [uebergabe335, Bool.true_and, decide_eq_true_eq]
    split <;> simp_all

/-- **§ 335 Abs 3 Satz 3 mit § 98 Abs 2:** Anmerkung nach Abs 1 im Zeitpunkt 5, Anmerkung der Zwangsverwaltung im Zeitpunkt 9; ein Erwerber, eingelangt im Zeitpunkt 7: im Rang der Anmerkung nach Abs 1 wirkt die Zwangsverwaltung gegen ihn, ohne Abs 3 Satz 3 nicht. Gleich mit § 138 für die Zwangsversteigerung. Beide Anmerkungen: Ersetzung. -/
theorem rang335_beispiele :
    Zwangsverwaltung97.wirkung98 .nein (mitRang97 ⟨.liegenschaft, kt 2026 12 1, none, some 9⟩ (some 5)) none 7 = .besteht ∧
    Zwangsverwaltung97.wirkung98 .nein ⟨.liegenschaft, kt 2026 12 1, none, some 9⟩ none 7 = .nichtGeregelt ∧
    Zwangsverwaltung97.wirkung98 .nein (mitRang97 ⟨.liegenschaft, kt 2026 12 1, none, some 9⟩ none) none 7 = .nichtGeregelt ∧
    mitRang97 ⟨.liegenschaft, kt 2026 12 1, none, none⟩ (some 5) = ⟨.liegenschaft, kt 2026 12 1, none, none⟩ ∧
    Versteigerung133.wirkung138 (mitRang133 ⟨.liegenschaft, kt 2026 12 1, none, some 9⟩ (some 5)) none 7 none = .besteht ∧
    Versteigerung133.wirkung138 ⟨.liegenschaft, kt 2026 12 1, none, some 9⟩ none 7 none = .nichtGeregelt ∧
    mitRang133 ⟨.liegenschaft, kt 2026 12 1, none, none⟩ (some 5) = ⟨.liegenschaft, kt 2026 12 1, none, none⟩ ∧
    rang335 (some 5) 9 = 5 ∧ rang335 none 9 = 9 ∧
    ersetzt335 true true = .besteht ∧ ersetzt335 true false = .nichtGeregelt ∧ ersetzt335 false true = .nichtGeregelt := by decide

/-- **§ 335 Abs 1 mit § 98 Abs 4 und § 135a:** Ist die Exekutionsbewilligung nach Abs 1 angemerkt, steht weder der Zwangsverwaltung noch der Zwangsversteigerung entgegen, dass der Verpflichtete nicht eingetragen ist (`Zwangsverwaltung97.eigentum98`, `Versteigerung133.eigentum135a`). -/
theorem anmerkung335_eigentum (uebergeben : Bool) :
    Zwangsverwaltung97.eigentum98 false true = .ausgeschlossen ∧
    Versteigerung133.eigentum135a .liegenschaft false true uebergeben = .ausgeschlossen := by
  cases uebergeben <;> decide

/-- **§ 335 Abs 5 (jede Person entscheidet):** Käufer einverleibt: auf seinen Antrag zu löschen, auf Antrag des Verpflichteten oder ohne Antrag `ausgeschlossen`. Überlassen: auf Antrag des Verpflichteten, nicht auf den des Käufers. Einstellung: von Amts wegen. Sonst nichts; beim Superädifikat gleich, beim Anteil `offen`. -/
theorem loeschung335_beispiele :
    loeschung335 .liegenschaft (some .kaeufer) true false false = .besteht ∧
    loeschung335 .liegenschaft (some .verpflichteter) true false false = .ausgeschlossen ∧
    loeschung335 .liegenschaft none true false false = .ausgeschlossen ∧
    loeschung335 .liegenschaft (some .verpflichteter) false true false = .besteht ∧
    loeschung335 .liegenschaft (some .kaeufer) false true false = .ausgeschlossen ∧
    loeschung335 .liegenschaft none false false true = .besteht ∧
    loeschung335 .liegenschaft (some .glaeubiger) false false false = .nichtGeregelt ∧
    loeschung335 .superaedifikat (some .kaeufer) true false false = .besteht ∧
    loeschung335 (.anteil true) (some .kaeufer) true false false = .offen := by decide

/-- **§ 335 Abs 4 und Abs 5 Z 2 (für alle Eingaben):** Hat der Verwalter die Liegenschaft nach Abs 4 überlassen müssen und hat er sie überlassen, ist die Anmerkung auf Antrag des Verpflichteten zu löschen. -/
theorem loeschung335_nach4 (k : Fristkalender) (v : Option KalenderTag) (a : Option (Antrag335 × KalenderTag)) (z : Bool) (t : KalenderTag)
    (h : uebergabe335 k v a z t .freieVerfuegung = .besteht) :
    loeschung335 .liegenschaft (some .verpflichteter) false (uebergabe335 k v a z t .freieVerfuegung == .besteht) false = .besteht := by
  simp [h, loeschung335, liegenschaft335]

end AustrianLawLean.EO.Freihandverkauf335

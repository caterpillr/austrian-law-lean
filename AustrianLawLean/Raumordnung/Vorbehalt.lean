import AustrianLawLean.Raumordnung.Plan
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorbehaltsflächen: Einlösung und Löschung (Tabelle je Land)

Die Gemeinde kann Flächen für öffentliche Zwecke (Schule, Kindergarten, Park, förderbarer Wohnbau) „vorbehalten“.
Der Eigentümer darf dann nur noch dem Vorbehaltszweck entsprechend bauen (siehe `Raumordnung.Zulaessigkeit`), und
das Gesetz gibt ihm dafür einen Ausgleich: Er kann die **Einlösung** der Fläche durch die Gemeinde verlangen, oder
der Vorbehalt **endet** nach einer Frist. Dieses Modul legt die Regeln von sieben Ländern nebeneinander
(Tabelle `einloesungsRegel`, `ablaufRegel`) und rechnet den Stand (`einloesung`, `ablaufStand`).

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Die Fassung vom 1. Jänner 2027
(`ris.py gesetz ... --datum 2027-01-01`) hat in allen gelesenen Gesetzen dieselben Bestimmungen mit denselben
Dokumentnummern.

| Land | Bestimmung | RIS-Dokument |
|---|---|---|
| Niederösterreich | NÖ Raumordnungsgesetz 2014 § 22 Abs 1, 2, 4 | `LNO40012632` |
| Oberösterreich | Oö. Raumordnungsgesetz 1994 § 19 Abs 1 bis 3 | `LOO40016682` |
| Salzburg | Salzburger Raumordnungsgesetz 2009 §§ 41, 42 | `LSB40010273`, `LSB40029638` |
| Tirol | Tiroler Raumordnungsgesetz 2022 § 52 Abs 2, 5 | `LTI40051981` |
| Vorarlberg | Raumplanungsgesetz § 20 Abs 1, 4, 10 | `LVB40043689` |
| Kärnten | Kärntner Raumordnungsgesetz 2021 § 29 Abs 4 | `LKT40015837` |
| Burgenland | Burgenländisches Raumplanungsgesetz 2019 § 41 Abs 2, 3 | `LBG40021150` |

Zitate (Wortlaut RIS):
* **Niederösterreich, § 22 (`LNO40012632`):** Abs 2: „Die Antragsberechtigten haben innerhalb von fünf Jahren nach dem Inkrafttreten des Flächenwidmungsplanes oder dessen Änderung das Eigentum an der Vorbehaltsfläche oder ein Recht zur Nutzung dieser zu erwerben oder, wenn der Verkauf oder die Begründung eines Nutzungsrechtes durch den Eigentümer abgelehnt oder eine Einigung über die Gegenleistung nicht erzielt wird, bei der Gemeinde einen Antrag auf Enteignung zu stellen.“ Abs 4: „Hat der Antragsberechtigte innerhalb der Frist die Vorbehaltsfläche oder das Recht nicht erworben und auch keinen Antrag auf Enteignung gestellt, dann ist über Antrag des Eigentümers der Vorbehaltsfläche der Vorbehalt durch Änderung des Flächenwidmungsplanes zu löschen.“
* **Burgenland, § 41 Abs 2, 3 (`LBG40021150`):** wortgleich im Kern: „[…] innerhalb von fünf Jahren nach dem Inkrafttreten des Flächenwidmungsplanes das Eigentum an der Vorbehaltsfläche oder ein dingliches Recht zur Nutzung dieser zu erwerben oder […] einen Antrag auf Enteignung zu stellen.“ Abs 3: „[…] dann ist über Antrag der Eigentümerin oder des Eigentümers der Vorbehalt durch Änderung des Flächenwidmungsplanes zu löschen. Die als Vorbehaltsfläche gewidmete Fläche darf im abgeänderten Flächenwidmungsplan nicht mehr als Vorbehaltsfläche ausgewiesen werden.“
* **Oberösterreich, § 19 Abs 2, 3 (`LOO40016682`):** „Der Eigentümer von Grundflächen, die als Vorbehaltsflächen festgelegt sind, kann nach Ablauf von sechs Jahren die Einlösung zum ortsüblichen Preis verlangen.“ „Kommt binnen zwei Jahren ab dem Zeitpunkt des Einlangens des Einlösungsbegehrens bei der Gemeinde ein Vertrag, mit dem die Gemeinde oder ein anderer Rechtsträger Eigentum oder ein dingliches Nutzungsrecht an den betreffenden Grundflächen erwirbt, nicht zustande, so ist die Widmung als Vorbehaltsfläche durch Änderung des Flächenwidmungsplanes aufzuheben.“
* **Tirol, § 52 Abs 2, 5 (`LTI40051981`):** „Auf Vorbehaltsflächen für den Gemeinbedarf dürfen nur Gebäude und sonstige bauliche Anlagen, die dem jeweiligen vorbehaltenen Verwendungszweck entsprechen, samt den dazugehörenden Nebengebäuden und Nebenanlagen errichtet werden.“ Abs 5: „[…] so kann der Grundeigentümer nach dem Ablauf von drei Jahren nach dem Inkrafttreten der Widmung als Vorbehaltsfläche für den Gemeinbedarf die Einlösung der Grundfläche durch die Gemeinde verlangen.“ „Kommt innerhalb eines Jahres nach der Einbringung des Einlösungsantrages eine Vereinbarung über die Einlösung der Grundfläche oder über die Bereitstellung eines Ersatzgrundstückes durch die Gemeinde nicht zustande und hebt die Gemeinde innerhalb dieser Frist die Widmung als Vorbehaltsfläche nicht auf, so gilt die Zustimmung der Gemeinde zur Einlösung der Grundfläche als gegeben.“
* **Vorarlberg, § 20 (`LVB40043689`):** Abs 1: „[…] können Flächen festgelegt werden, die Zwecken des Gemeinbedarfs dienen oder für solche Zwecke voraussichtlich innerhalb von 20 Jahren benötigt werden (Vorbehaltsflächen).“ Abs 4: „Eigentümer von Grundstücken, die als Vorbehaltsfläche gewidmet sind, können von der Gemeinde verlangen, dass das Grundstück eingelöst wird.“ „[…] binnen eines Jahres schriftlich mitzuteilen, dass sie den Antrag annehmen, andernfalls die Widmung als Vorbehaltsfläche entfällt.“ Abs 10: „Die Widmung als Vorbehaltsfläche ist auf Antrag des Grundeigentümers binnen eines Jahres zu löschen, wenn a) die Frist nach Abs. 1 abgelaufen ist und nicht eine neuerliche Widmung nach Abs. 9 erfolgt […].“
* **Kärnten, § 29 Abs 4 (`LKT40015837`):** „Nach Ablauf von vier Jahren kann der Eigentümer von Grundflächen, die als Vorbehaltsflächen festgelegt worden sind, von der Gemeinde die Einlösung der Grundstücke verlangen. Begehrt der Grundeigentümer die Einlösung, so hat die Gemeinde innerhalb eines Jahres die Grundstücke zum ortsüblichen Verkehrswert zu erwerben oder – wenn sie hiezu nicht bereit ist – den Vorbehalt aufzuheben.“
* **Salzburg, §§ 41, 42 (`LSB40010273`, `LSB40029638`):** § 41 Abs 4: „Die Eigentümer von Vorbehaltsflächen gemäß Abs. 1 können nach Ablauf von drei Jahren ab Rechtswirksamkeit der Kennzeichnung bei der Landesregierung die Einlösung der Grundstücke durch die Gemeinde beantragen. Das Einlösungsverfahren ist durchzuführen, wenn binnen Jahresfrist ab Einlangen des Antrages keine einvernehmliche Regelung zustande kommt und der Vorbehalt nicht gelöscht wird.“ Abs 5: „Die Löschung ist vorzunehmen, wenn […] 2. seit der Kennzeichnung des Vorbehalts fünf Jahre verstrichen sind und weder ein Einlösungsverfahren anhängig noch vor Ablauf dieser Frist eine Kennzeichnung der Verlängerung des Vorbehalts erfolgt ist. Ein Vorbehalt kann einmal um längstens drei Jahre verlängert werden.“ § 42 Abs 4 (förderbarer Wohnbau): „Anstelle der Frist von fünf Jahren gemäß § 41 Abs 5 Z 2 gilt jedoch bei unbefristeten Widmungen eine Frist von zehn Jahren.“

## Rechtsprechung

Zu diesen Bestimmungen wurde keine Rechtsprechung gefunden: `ris.py judikatur` mit den Normen „ROG Tir 2022 §52“, „ROG NÖ 2014 §22“, „ROG 1994 §19“, „ROG Slbg 2009 §41“ und „ROG Slbg 2009 §42“ (Vwgh) ergab jeweils 0 Treffer; für die übrigen Länder wurde nicht abgefragt. Das ist eine Lücke der Abfrage (die Schreibweise der Norm im RIS ist nicht einheitlich), kein Beleg dafür, dass es keine Entscheidungen gibt.

## Befunde

* **Wie lange ein Eigentümer warten muss, ist verschieden (`einloesungsRegel`, `wartefrist_tabelle`):** Vorarlberg: sofort, Tirol und Salzburg: nach drei Jahren, Kärnten: nach vier, Oberösterreich: nach sechs. In Niederösterreich und im Burgenland gibt es kein Einlösungsverlangen im gelesenen Wortlaut; dort muss der Begünstigte innerhalb von fünf Jahren erwerben oder die Enteignung beantragen (`ablaufRegel`).
* **Das Schweigen der Gemeinde wirkt je nach Land verschieden (`schweigen_folge`):** In Tirol gilt nach einem Jahr ohne Vereinbarung und ohne Aufhebung die Zustimmung der Gemeinde zur Einlösung als gegeben (`Folge.zustimmungGilt`). In Vorarlberg entfällt die Widmung (`widmungEntfaellt`); in Oberösterreich ist sie nach zwei Jahren durch Änderung des Flächenwidmungsplanes aufzuheben (`aufhebungPflicht`); in Kärnten muss die Gemeinde binnen eines Jahres erwerben oder aufheben (`mussErwerbenOderAufheben`); in Salzburg ist das Einlösungsverfahren durchzuführen (`verfahrenDurchzufuehren`). Nur Tirol macht aus dem Schweigen eine Einlösung (`nur_tirol_zustimmungGilt`).
* **Der Vorbehalt kann durch Zeitablauf enden oder zu löschen sein (`ablaufRegel`):** Niederösterreich und Burgenland nach fünf Jahren ohne Erwerb und ohne Enteignungsantrag (Löschung auf Antrag des Eigentümers; eine Wiederausweisung ist dann unzulässig), Vorarlberg nach 20 Jahren (Löschung auf Antrag binnen eines Jahres), Salzburg nach fünf Jahren (zehn beim förderbaren Wohnbau bei unbefristeten Widmungen, § 42 Abs 4), einmal verlängerbar um bis zu drei Jahre; dort ist die Löschung „vorzunehmen“, also von Amts wegen (`ablauf_beispiele`). In Niederösterreich, im Burgenland und in Vorarlberg „endet“ der Vorbehalt also nicht von selbst: Er bleibt, bis er auf Antrag gelöscht wird.
* **In Oberösterreich, Tirol und Kärnten gibt es keine Ablauffrist des Vorbehalts im gelesenen Wortlaut;** der Eigentümer ist auf das Einlösungsverlangen angewiesen (`keine_ablauffrist`).

**Annahmen:** (1) Die Fristen sind in ganzen Jahren; „nach Ablauf von drei Jahren“ liest das Modell als: Antrag erst nach dem Jahrestag (`Datum.lt (inkraft.plusJahre 3) antrag`); bei Wartefrist 0 (Vorarlberg) ab Inkrafttreten. „Innerhalb eines Jahres“ ab Einlangen: das Ende ist der Jahrestag (Klemmregel für den 29. Februar); das Gesetz ordnet keine Fristenberechnung an, es ist eine Lesart. (2) Die Zeiten, in denen die Gemeinde reagiert (Vereinbarung, Aufhebung), sind Eingabe (`Reaktion`); ob eine Vereinbarung gültig ist, prüft das Modell nicht. (3) Für Salzburg gilt § 41 Abs 4 sinngemäß auch für den Vorbehalt für den Wohnbau (§ 42 Abs 4); die Einlösung beantragt der Eigentümer bei der Landesregierung, nicht bei der Gemeinde (Modell: gleich). (4) `ablaufStand` rechnet den Fristbeginn mit der Kennzeichnung (Salzburg), der Rechtswirksamkeit des Flächenwidmungsplanes (Niederösterreich, Burgenland) beziehungsweise der Widmung (Vorarlberg); der Zeitpunkt ist Eingabe.

## Nicht modelliert

* Die Voraussetzungen der Festlegung (Bedarf, Siedlungsschwerpunkt, Mindestgeschoßflächenzahl, Eigenbedarf in Salzburg § 42 Abs 1, Eignung der Fläche in Tirol § 52 Abs 3, Vorrang gemeindeeigener Flächen), der Vorbehaltszweck selbst (Eingabe `dientVorbehaltszweck` in `Raumordnung.Zulaessigkeit`), die Höhe der Einlösungsentschädigung (ortsüblicher Preis oder Verkehrswert; in Niederösterreich § 22 Abs 9, 10 nach dem Verkehrswert vor der Ausweisung), das Enteignungsverfahren und die Rückübereignung (Niederösterreich § 22 Abs 14, Vorarlberg § 20 Abs 8).
* Die neuerliche Widmung nach Löschung (Vorarlberg § 20 Abs 9: zehn Jahre; Salzburg § 41 Abs 2: erst nach fünf vorbehaltsfreien Jahren).
* Steiermark und Wien: in den gelesenen Bestimmungen keine Vorbehaltsflächen (Steiermark § 42 enthält nur eine Aufforderung an Eigentümer, Grundstücke zum Kauf anzubieten).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Raumordnung.Vorbehalt

open Grundlagen

/-- Was folgt, wenn die Gemeinde auf das Einlösungsverlangen nicht in der Frist reagiert. -/
inductive Folge
  /-- Die Zustimmung der Gemeinde zur Einlösung gilt als gegeben (Tirol § 52 Abs 5). -/
  | zustimmungGilt
  /-- Die Widmung als Vorbehaltsfläche entfällt (Vorarlberg § 20 Abs 4). -/
  | widmungEntfaellt
  /-- Die Widmung ist durch Änderung des Flächenwidmungsplanes aufzuheben (Oberösterreich § 19 Abs 3). -/
  | aufhebungPflicht
  /-- Die Gemeinde muss erwerben oder den Vorbehalt aufheben (Kärnten § 29 Abs 4). -/
  | mussErwerbenOderAufheben
  /-- Das Einlösungsverfahren ist durchzuführen (Salzburg § 41 Abs 4). -/
  | verfahrenDurchzufuehren
  deriving DecidableEq, Repr

/-- Die Regel über das Einlösungsverlangen des Eigentümers. -/
structure Einloesung where
  /-- Der Eigentümer darf nach Ablauf dieser Jahre verlangen; 0: jederzeit. -/
  wartejahre : Nat
  /-- Frist in Jahren ab Einlangen des Verlangens, in der die Gemeinde reagieren muss. -/
  gemeindejahre : Nat
  /-- Folge, wenn die Gemeinde in der Frist nicht reagiert. -/
  folge : Folge
  deriving DecidableEq, Repr

/-- Die Einlösungsregel des Landes (Tirol § 52 Abs 5, Oberösterreich § 19 Abs 2, 3, Vorarlberg § 20 Abs 4, Salzburg § 41 Abs 4, Kärnten § 29 Abs 4); `none`: im gelesenen Wortlaut kein Einlösungsverlangen (Niederösterreich, Burgenland; Wien und Steiermark kennen keine Vorbehaltsflächen im gelesenen Wortlaut). -/
def einloesungsRegel : Bundesland → Option Einloesung
  | .tirol => some ⟨3, 1, .zustimmungGilt⟩
  | .oberoesterreich => some ⟨6, 2, .aufhebungPflicht⟩
  | .vorarlberg => some ⟨0, 1, .widmungEntfaellt⟩
  | .salzburg => some ⟨3, 1, .verfahrenDurchzufuehren⟩
  | .kaernten => some ⟨4, 1, .mussErwerbenOderAufheben⟩
  | .wien | .niederoesterreich | .steiermark | .burgenland => none

/-- Die Reaktion der Gemeinde auf das Einlösungsverlangen. -/
inductive Reaktion
  /-- Keine Reaktion. -/
  | keine
  /-- Einigung oder Annahme (Vereinbarung, Vertrag, Annahmeerklärung). -/
  | einigung
  /-- Die Gemeinde hebt den Vorbehalt auf. -/
  | aufhebung
  deriving DecidableEq, Repr

/-- Der Stand eines Einlösungsverlangens. -/
inductive EStand
  /-- Der Eigentümer darf noch nicht verlangen (Wartefrist läuft). -/
  | zuFrueh
  /-- Die Gemeinde hat bis zum genannten Tag (einschließlich) Zeit. -/
  | wartet (bis : Datum)
  /-- Einigung: der Vorbehalt ist durch Einlösung erledigt. -/
  | erledigtEinigung
  /-- Die Gemeinde hat den Vorbehalt aufgehoben. -/
  | erledigtAufhebung
  /-- Die Frist ist ohne Reaktion abgelaufen; die Folge nennt das Land. -/
  | abgelaufen (folge : Folge)
  deriving DecidableEq, Repr

/-- Darf der Eigentümer am Tag `antrag` die Einlösung verlangen? Bei Wartefrist 0 ab dem Tag des Inkrafttretens, sonst erst nach dem Jahrestag (Lesart: „nach Ablauf“). -/
def darfVerlangen (e : Einloesung) (inkraft antrag : Datum) : Bool :=
  if e.wartejahre = 0 then Datum.le inkraft antrag
  else Datum.lt (inkraft.plusJahre e.wartejahre) antrag

/-- Der Stand eines Einlösungsverlangens am Tag `heute`: Inkrafttreten der Widmung (beziehungsweise Rechtswirksamkeit der Kennzeichnung), Tag des Verlangens, Reaktion der Gemeinde. `none`: Das Land hat im gelesenen Wortlaut kein Einlösungsverlangen. -/
def einloesung (land : Bundesland) (inkraft antrag heute : Datum) (r : Reaktion) : Option EStand :=
  match einloesungsRegel land with
  | none => none
  | some e =>
    if darfVerlangen e inkraft antrag = false then some .zuFrueh
    else
      match r with
      | .einigung => some .erledigtEinigung
      | .aufhebung => some .erledigtAufhebung
      | .keine =>
        let ende := antrag.plusJahre e.gemeindejahre
        if Datum.le heute ende then some (.wartet ende) else some (.abgelaufen e.folge)

/-- Wie der Vorbehalt von selbst endet. -/
inductive Loeschung
  /-- Die Löschung erfolgt auf Antrag des Eigentümers (Niederösterreich, Burgenland, Vorarlberg). -/
  | aufAntrag
  /-- Die Löschung ist vorzunehmen (Salzburg § 41 Abs 5: „Die Löschung ist vorzunehmen“). -/
  | vonAmtswegen
  deriving DecidableEq, Repr

/-- Die Regel über das Ende des Vorbehalts durch Zeitablauf. -/
structure Ablauf where
  /-- Frist in Jahren. -/
  jahre : Nat
  /-- Frist in Jahren beim förderbaren Wohnbau (Salzburg § 42 Abs 4: „bei unbefristeten Widmungen“ zehn Jahre; für befristete Widmungen gilt auch beim Wohnbau die Frist `jahre`, das Modell unterscheidet das nicht: Eingabe `wohnbau` nur setzen, wenn die Widmung unbefristet ist). -/
  wohnbauJahre : Nat
  /-- Art der Löschung. -/
  loeschung : Loeschung
  /-- Höchstmaß der einmaligen Verlängerung in Jahren, falls vorgesehen (Salzburg: drei). -/
  verlaengerung : Option Nat
  deriving DecidableEq, Repr

/-- Die Ablaufregel des Landes (Niederösterreich § 22 Abs 2, 4, Burgenland § 41 Abs 2, 3: fünf Jahre; Salzburg § 41 Abs 5, § 42 Abs 4; Vorarlberg § 20 Abs 1, 10: 20 Jahre); `none`: im gelesenen Wortlaut keine Ablauffrist. -/
def ablaufRegel : Bundesland → Option Ablauf
  | .niederoesterreich => some ⟨5, 5, .aufAntrag, none⟩
  | .burgenland => some ⟨5, 5, .aufAntrag, none⟩
  | .salzburg => some ⟨5, 10, .vonAmtswegen, some 3⟩
  | .vorarlberg => some ⟨20, 20, .aufAntrag, none⟩
  | .wien | .oberoesterreich | .steiermark | .tirol | .kaernten => none

/-- Der Stand eines Vorbehalts. -/
inductive AStand
  /-- Der Vorbehalt besteht (die Frist läuft noch). -/
  | besteht
  /-- Die Frist ist ohne Erwerb abgelaufen; der Eigentümer kann die Löschung beantragen. -/
  | loeschbarAufAntrag
  /-- Die Frist ist ohne Erwerb abgelaufen; die Löschung ist vorzunehmen. -/
  | zuLoeschen
  /-- Die Gemeinde (der Begünstigte) hat erworben, ein Verfahren ist anhängig oder ein Antrag auf Enteignung ist gestellt: der Zeitablauf wirkt nicht. -/
  | erledigt
  /-- Die gewählte Verlängerung ist länger als das Gesetz zulässt. -/
  | verlaengerungUnzulaessig
  deriving DecidableEq, Repr

/-- Der Stand des Vorbehalts am Tag `heute`: Beginn der Frist, `wohnbau` (Salzburg: Vorbehalt für förderbaren Wohnbau bei unbefristeter Widmung), `erworben` (Erwerb, Enteignungsantrag oder anhängiges Einlösungsverfahren), `verlaengert` (Jahre der Verlängerung, 0: keine). `none`: im gelesenen Wortlaut keine Ablauffrist. -/
def ablaufStand (land : Bundesland) (wohnbau : Bool) (beginn heute : Datum) (erworben : Bool)
    (verlaengert : Nat) : Option AStand :=
  match ablaufRegel land with
  | none => none
  | some a =>
    if a.verlaengerung.getD 0 < verlaengert then some .verlaengerungUnzulaessig
    else if erworben then some .erledigt
    else
      let basis := if wohnbau then a.wohnbauJahre else a.jahre
      let ende := beginn.plusJahre (basis + verlaengert)
      if Datum.le heute ende then some .besteht
      else
        match a.loeschung with
        | .aufAntrag => some .loeschbarAufAntrag
        | .vonAmtswegen => some .zuLoeschen

/-- Befund: Wartefrist des Eigentümers bis zum Einlösungsverlangen je Land (Vorarlberg 0, Tirol und Salzburg 3, Kärnten 4, Oberösterreich 6 Jahre); Niederösterreich und Burgenland haben kein Einlösungsverlangen im gelesenen Wortlaut. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem wartefrist_tabelle :
    (einloesungsRegel .vorarlberg).map (·.wartejahre) = some 0 ∧
    (einloesungsRegel .tirol).map (·.wartejahre) = some 3 ∧
    (einloesungsRegel .salzburg).map (·.wartejahre) = some 3 ∧
    (einloesungsRegel .kaernten).map (·.wartejahre) = some 4 ∧
    (einloesungsRegel .oberoesterreich).map (·.wartejahre) = some 6 ∧
    einloesungsRegel .niederoesterreich = none ∧
    einloesungsRegel .burgenland = none := by
  decide

/-- Befund: Nur in Tirol macht das Schweigen der Gemeinde aus dem Einlösungsverlangen eine Einlösung (`Folge.zustimmungGilt`). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem nur_tirol_zustimmungGilt (land : Bundesland) :
    (einloesungsRegel land).map (·.folge) = some .zustimmungGilt ↔ land = .tirol := by
  cases land <;> decide

/-- Befund: Die Folge des Schweigens je Land. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem schweigen_folge :
    (einloesungsRegel .tirol).map (·.folge) = some .zustimmungGilt ∧
    (einloesungsRegel .vorarlberg).map (·.folge) = some .widmungEntfaellt ∧
    (einloesungsRegel .oberoesterreich).map (·.folge) = some .aufhebungPflicht ∧
    (einloesungsRegel .kaernten).map (·.folge) = some .mussErwerbenOderAufheben ∧
    (einloesungsRegel .salzburg).map (·.folge) = some .verfahrenDurchzufuehren := by
  decide

/-- Befund: In Oberösterreich, Tirol und Kärnten endet der Vorbehalt im gelesenen Wortlaut nicht durch Zeitablauf. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem keine_ablauffrist :
    ablaufRegel .oberoesterreich = none ∧ ablaufRegel .tirol = none ∧ ablaufRegel .kaernten = none := by
  decide

/-- Befund: Nur Salzburg lässt den Vorbehalt einmal verlängern (um bis zu drei Jahre). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem verlaengerung_nur_salzburg (land : Bundesland) :
    ((ablaufRegel land).bind (·.verlaengerung)).isSome = true ↔ land = .salzburg := by
  cases land <;> decide

/-- Befund: Ein Einlösungsverlangen vor Ablauf der Wartefrist ist `zuFrueh`, gleichgültig was die Gemeinde tut (Land mit Regel). -/
theorem zu_frueh_unabhaengig_von_reaktion (land : Bundesland) (e : Einloesung) (inkraft antrag heute : Datum)
    (r : Reaktion) (h : einloesungsRegel land = some e) (hd : darfVerlangen e inkraft antrag = false) :
    einloesung land inkraft antrag heute r = some .zuFrueh := by
  simp [einloesung, h, hd]

/-- Befund: `EStand.abgelaufen` setzt voraus, dass der Eigentümer verlangen durfte, die Gemeinde nicht reagiert hat und die Frist vorbei ist. -/
theorem abgelaufen_setzt_voraus (land : Bundesland) (inkraft antrag heute : Datum) (r : Reaktion) (f : Folge)
    (h : einloesung land inkraft antrag heute r = some (.abgelaufen f)) :
    ∃ e, einloesungsRegel land = some e ∧ darfVerlangen e inkraft antrag = true ∧ r = .keine ∧
      Datum.le heute (antrag.plusJahre e.gemeindejahre) = false ∧ f = e.folge := by
  unfold einloesung at h
  cases hr : einloesungsRegel land with
  | none => simp [hr] at h
  | some e =>
    simp only [hr] at h
    cases hd : darfVerlangen e inkraft antrag
    · simp [hd] at h
    · cases r with
      | einigung => simp [hd] at h
      | aufhebung => simp [hd] at h
      | keine =>
        by_cases hle : Datum.le heute (antrag.plusJahre e.gemeindejahre) = true
        · simp [hd, hle] at h
        · refine ⟨e, rfl, hd, rfl, ?_, ?_⟩
          · simpa using hle
          · simp [hd, hle] at h
            exact h.symm

/-- Befund: `AStand.zuLoeschen` und `loeschbarAufAntrag` gibt es nur nach Fristablauf ohne Erwerb. -/
theorem loeschung_nur_nach_ablauf (land : Bundesland) (w : Bool) (beginn heute : Datum) (erw : Bool)
    (v : Nat) (s : AStand) (h : ablaufStand land w beginn heute erw v = some s)
    (hs : s = .zuLoeschen ∨ s = .loeschbarAufAntrag) : erw = false := by
  unfold ablaufStand at h
  cases hr : ablaufRegel land with
  | none => simp [hr] at h
  | some a =>
    simp only [hr] at h
    cases erw with
    | false => rfl
    | true =>
      by_cases hv : a.verlaengerung.getD 0 < v
      · simp [hv] at h
        subst h
        rcases hs with hs | hs <;> cases hs
      · simp [hv] at h
        subst h
        rcases hs with hs | hs <;> cases hs

/-- Beispiele für alle Ausgänge von `einloesung` (Nicht-Leerheit): Tirol, Widmung in Kraft am 1. 3. 2020. Am 1. 3. 2023 darf der Eigentümer noch nicht verlangen (nach Ablauf von drei Jahren), am 2. 3. 2023 schon; ohne Reaktion läuft die Gemeinde-Frist bis 2. 3. 2024, am 3. 3. 2024 gilt die Zustimmung als gegeben; Einigung und Aufhebung beenden das Verfahren; Niederösterreich hat kein Verlangen. -/
theorem einloesung_beispiele :
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ ⟨2023, 3, 1⟩ .keine = some .zuFrueh ∧
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ ⟨2023, 6, 1⟩ .keine = some (.wartet ⟨2024, 3, 2⟩) ∧
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ ⟨2024, 3, 2⟩ .keine = some (.wartet ⟨2024, 3, 2⟩) ∧
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ ⟨2024, 3, 3⟩ .keine = some (.abgelaufen .zustimmungGilt) ∧
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ ⟨2023, 6, 1⟩ .einigung = some .erledigtEinigung ∧
    einloesung .tirol ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ ⟨2023, 6, 1⟩ .aufhebung = some .erledigtAufhebung ∧
    einloesung .vorarlberg ⟨2020, 3, 1⟩ ⟨2020, 3, 1⟩ ⟨2021, 3, 2⟩ .keine = some (.abgelaufen .widmungEntfaellt) ∧
    einloesung .oberoesterreich ⟨2020, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ .keine = some (.abgelaufen .aufhebungPflicht) ∧
    einloesung .niederoesterreich ⟨2020, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ .keine = none := by
  decide

/-- Beispiele für alle Ausgänge von `ablaufStand` (Nicht-Leerheit): Niederösterreich, Widmung am 1. 3. 2020: am 1. 3. 2025 besteht der Vorbehalt noch, am 2. 3. 2025 kann der Eigentümer die Löschung beantragen; mit Erwerb ist der Zeitablauf wirkungslos. Salzburg: nach fünf Jahren ist zu löschen, beim Wohnbau erst nach zehn, mit Verlängerung um drei Jahre nach acht; vier Jahre Verlängerung sind unzulässig; Tirol hat keine Ablauffrist. -/
theorem ablauf_beispiele :
    ablaufStand .niederoesterreich false ⟨2020, 3, 1⟩ ⟨2025, 3, 1⟩ false 0 = some .besteht ∧
    ablaufStand .niederoesterreich false ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ false 0 = some .loeschbarAufAntrag ∧
    ablaufStand .niederoesterreich false ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ true 0 = some .erledigt ∧
    ablaufStand .salzburg false ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ false 0 = some .zuLoeschen ∧
    ablaufStand .salzburg true ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ false 0 = some .besteht ∧
    ablaufStand .salzburg false ⟨2020, 3, 1⟩ ⟨2028, 3, 1⟩ false 3 = some .besteht ∧
    ablaufStand .salzburg false ⟨2020, 3, 1⟩ ⟨2028, 3, 2⟩ false 3 = some .zuLoeschen ∧
    ablaufStand .salzburg false ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ false 4 = some .verlaengerungUnzulaessig ∧
    ablaufStand .tirol false ⟨2020, 3, 1⟩ ⟨2040, 3, 2⟩ false 0 = none := by
  decide

end AustrianLawLean.Raumordnung.Vorbehalt

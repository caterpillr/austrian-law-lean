import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserschutz- und Schongebiete, künftige Wasserversorgung, Anschlusszwang, Heilquellen (§§ 34 bis 37 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 34 (`NOR40151488`), § 35 (`NOR12141171`), § 36 (`NOR12141121`), § 37 (`NOR12141172`). § 34 gilt in dieser Fassung seit 19. Juni 2013, die §§ 35 bis 37 laut RIS seit 1. Oktober 1997.

Zitate:
* **§ 34 WRG:**
  * § 34 Abs 1 Satz 1: „Zum Schutze von Wasserversorgungsanlagen gegen Verunreinigung (§ 30 Abs. 2) oder gegen eine Beeinträchtigung ihrer Ergiebigkeit kann die zur Bewilligung dieser Anlagen zuständige Wasserrechtsbehörde – zum Schutze von nicht bewilligungspflichtigen Wasserversorgungsanlagen die Bezirksverwaltungsbehörde – durch Bescheid besondere Anordnungen über die Bewirtschaftung oder sonstige Benutzung von Grundstücken und Gewässern treffen, die Errichtung bestimmter Anlagen untersagen und entsprechende Schutzgebiete bestimmen.“
  * § 34 Abs 1 Satz 2: „Darüber hinaus kann – nach Anhörung der gesetzlichen Interessenvertretungen – auch der Betrieb bestehender Anlagen und Unternehmungen im notwendigen Ausmaß eingeschränkt werden.“
  * § 34 Abs 1 Satz 3: „Die besonderen Anordnungen sind tunlichst gleichzeitig in jenem Bescheid, mit dem die wasserrechtliche Bewilligung für die zu schützende Anlage erteilt wird, zu treffen.“
  * § 34 Abs 1 Satz 4: „Die Änderung solcher Anordnungen ist zulässig, wenn der Schutz der Wasserversorgung dies gestattet oder erfordert.“
  * § 34 Abs 2 Satz 1: „Zum Schutz der allgemeinen Wasserversorgung kann der Landeshauptmann ferner mit Verordnung bestimmen, daß in einem näher zu bezeichnenden Teil des Einzugsgebietes (Schongebiet) Maßnahmen, die die Beschaffenheit, Ergiebigkeit oder Spiegellage des Wasservorkommens zu gefährden vermögen, vor ihrer Durchführung der Wasserrechtsbehörde anzuzeigen sind oder der wasserrechtlichen Bewilligung bedürfen, oder nicht oder nur in bestimmter Weise zulässig sind.“
  * § 34 Abs 2 Satz 2: „Zugleich kann die wasserrechtliche Bewilligung für solche Maßnahmen an die Wahrung bestimmter Gesichtspunkte gebunden werden.“
  * § 34 Abs 2 Satz 3: „Solche Regelungen sind im gebotenen Maße nach Maßgabe der örtlichen Verhältnisse abgestuft zu treffen.“
  * § 34 Abs 2 Satz 4: „Die Anordnung von Betretungsverboten darf überdies nur insoweit erfolgen, als das Interesse am Schutz der Wasserversorgung die Interessen von Berechtigten oder der Allgemeinheit am freien Zugang zu den in Betracht kommenden Flächen übersteigt.“
  * § 34 Abs 2a Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft ist zur Erlassung einer Verordnung nach Abs. 2 zuständig, wenn“
  * § 34 Abs 2a lit a: „eine ländergrenzenübergreifende Regelung erforderlich ist, oder“
  * § 34 Abs 2a lit b: „die Regelung gemeinsam mit einer wasserwirtschaftlichen Rahmenverfügung zu treffen ist.“
  * § 34 Abs 3: „Auf anzeigepflichtige Maßnahmen gemäß Abs. 2 findet § 114 Anwendung.“
  * § 34 Abs 4: „Wer nach den vorstehenden Bestimmungen seine Grundstücke und Anlagen oder ein Nutzungsrecht im Sinne des Grundsatzgesetzes 1951 über die Behandlung der Wald- und Weidenutzungsrechte sowie besonderer Felddienstbarkeiten, BGBl. Nr. 103, nicht auf die Art oder in dem Umfang nutzen kann, wie es ihm auf Grund bestehender Rechte zusteht, ist dafür vom Wasserberechtigten angemessen zu entschädigen (§ 117).“
  * § 34 Abs 5: „Auf Antrag der Wasserrechtsbehörde sind die sich aus ihren Anordnungen ergebenden Beschränkungen im Grundbuch ersichtlich zu machen.“
  * § 34 Abs 6: „Soweit Maßnahmen und Anlagen, die eine Wasserversorgung im Sinne der vorstehenden Bestimmungen beeinträchtigen können, den Gegenstand eines behördlichen Verfahrens bilden, hat das in Betracht kommende Wasserversorgungsunternehmen oder die in Betracht kommende Gemeinde Parteistellung im Sinne des § 8 AVG.“
  * § 34 Abs 7 Satz 1: „Die Vollziehung einer gemäß Abs. 2 oder 2a erlassenen Verordnung obliegt der Bezirksverwaltungsbehörde.“
  * § 34 Abs 7 Satz 2: „Bedarf eine gemäß Abs. 2 bewilligungs- oder anzeigepflichtige Maßnahme noch einer weiteren, in die Zuständigkeit des Landeshauptmannes oder des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft fallenden wasserrechtlichen Bewilligung, so ist diese Behörde zuständig.“
* **§ 35 WRG:**
  * § 35 Satz 1: „Zur Sicherung des künftigen Trink- und Nutzwasserbedarfes können, wenn das zu schützende Wasservorkommen geeignet und dafür erforderlich ist, nach Prüfung der Verhältnisse und Abwägung der Interessen gleichfalls Anordnungen im Sinne des § 34 erlassen werden.“
  * § 35 Satz 2: „Einschränkungen fremder Rechte sind jedoch nur so weit zulässig, als eine nach § 34 Abs. 4 gebührende Entschädigungsleistung gesichert ist.“
  * § 35 Satz 3: „Wer eine solche Entschädigungsleistung übernommen hat, ist in allen das geschützte Wasservorkommen betreffenden Verfahren Partei.“
* **§ 36 WRG:**
  * § 36 Abs 1 Satz 1: „Zur Wahrung der Interessen eines gemeinnützigen öffentlichen Wasserversorgungsunternehmens kann ein Anschlußzwang vorgesehen, ferner die Einschränkung der Errichtung eigener Wasserversorgungsanlagen oder deren Auflassung dann verfügt werden, wenn und insoweit die Weiterbenutzung bestehender Anlagen die Gesundheit gefährden oder die Errichtung neuer Anlagen den Bestand der öffentlichen Wasserleitung in wirtschaftlicher Beziehung bedrohen könnte.“
  * § 36 Abs 1 Satz 2: „Die näheren Bestimmungen bleiben der Landesgesetzgebung überlassen.“
  * § 36 Abs 2: „Gegenüber Betriebswasserleitungen öffentlicher Eisenbahnen darf ein Anschlußzwang nur vorgesehen werden, wenn und insoweit die Benutzung solcher Anlagen die Gesundheit gefährden könnte.“
* **§ 37 WRG:**
  * § 37: „Auf den Schutz natürlicher oder künstlich erschlossener Heilquellen und Heilmoore gegen Beeinflussung ihrer Beschaffenheit und Ergiebigkeit finden die Bestimmungen des § 34 sinngemäß Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH/Justiz Norm „WRG §34“ (8 Rechtssätze gesehen), „§35“, „§36“ (gesehen), „§37“ (0 Treffer); VwGH Norm „WRG 1959 §34“ mit Suchwort „Entschädigung“ (28, erste zehn gelesen), „§35“ (8, alle gesehen), „§36“ (0 Treffer), „§37“ (6, alle gesehen); VfGH Norm „WRG 1959 §34“ (6 Treffer, nur Kopfdaten gesehen). LVwG nicht abgefragt. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **OGH, RS0132922 (ECLI:AT:OGH0002:2019:RS0132922, zuletzt 23. 10. 2019):** »Eine Entschädigungspflicht nach § 34 Abs 4 WRG besteht nicht nur bei einem Eingriff in bestehende Rechte durch einen Schutzgebietsbescheid nach § 34 Abs 1 WRG, sondern auch bei Anordnungen gemäß Abs 2 leg cit durch eine Schutzgebietsverordnung.« Deckt `entschaedigung34`: Verordnung und Bescheid.
* **OGH, RS0132924 (ECLI:AT:OGH0002:2019:RS0132924, zuletzt 23. 10. 2019):** »Freiwillig eingegangene Nutzungsbeschränkungen sind bei der Bemessung der Entschädigung jedenfalls dann – in dem Sinn, dass dann kein „bestehendes Recht“ iSd § 34 Abs 4 WRG angenommen werden kann – zu berücksichtigen, wenn der Grundeigentümer für den Verzicht auf bestimmte Nutzungsmöglichkeiten eine finanzielle Zuwendung erhält.« Deckt den Parameter `freiwilligGegenGeld`.
* **VwGH Ra 2014/07/0086 (29. 10. 2015), § 34 Abs 4 (AT:VWGH:2015:RA2014070086.L02):** »Die Frage, ob eine Schutzgebietsfestlegung nach § 34 WRG 1959 von der Entscheidung über die zu leistende Entschädigung nach § 34 Abs. 4 iVm § 117 WRG 1959 trennbar ist, ist zu bejahen.« Entschädigung und Schutzgebietsfestlegung sind trennbar; Verfahren nicht modelliert.
* **VwGH 90/07/0116 (10. 12. 1991), § 34 Abs 4 (AT:VWGH:1991:1990070116.X01):** »Parteien, denen bloß die Eigenschaft von an einem in ein Schutzgebiet nach § 34 Abs 1 WRG einbezogenen Grundstück eines Dritten in Form eines Gehrechtes und Fahrtrechtes dinglich Berechtigten zukommt, mangelt es im Grunde des § 34 Abs 4 WRG an der Legitimation zur Stellung eines Antrages auf Entschädigung nach dieser Gesetzesstelle.« Dienstbarkeitsberechtigte: Nicht modelliert, die Eingabe `nutzungZustehend` setzt ein Recht am eigenen Grundstück oder Nutzungsrecht voraus.
* **VwGH 2008/07/0148 (26. 5. 2011), § 35 (AT:VWGH:2011:2008070148.X01):** »Anders als bei einer schon bestehenden Wasserversorgungsanlage (Hinweis E 24. März 2011, 2007/07/0109) kommt im Fall der Sicherung des künftigen Trink- und Nutzwasserbedarfs einer Gemeinde dieser kein subjektives Recht auf Erlassung einer Maßnahme nach § 35 WRG 1959 zu.« Deckt, dass § 35 keinen Anspruch gibt; das Modell liefert nur „nicht ausgeschlossen“.
* **VwGH 87/07/0195 (20. 9. 1988), § 35 (AT:VWGH:1988:1987070195.X01):** »Eine Interessenabwägung ist lediglich für die Erlassung einer auf § 35 gestützten Verordnung, nicht aber für die Erlassung materieller Verwaltungsakte auf Grund der Verordnung (hier: Abweisung eines Ansuchens um wasserrechtliche Bewilligung einer Nassbaggerung im Schongebiet) vorgesehen.« Die Interessenabwägung der `anordnung35NichtAusgeschlossen` betrifft die Verordnung.
* **OGH, RS0082572 (ECLI:AT:OGH0002:1979:RS0082572, zuletzt 13. 7. 1979):** »Es kann nicht im Belieben der mit der Einzäunung betrauten Personen stehen, wie sie das Quellenschutzgebiet um die Quelle anordnen, auch wenn hiebei letztlich eine kleinere (aber andere) Fläche als im Bescheid festgelegt, eingezäunt wird. Die Behörde hat zu bestimmen, wie weit das Quellenschutzgebiet reicht. Die Organe, die diese Maßnahme durchführen, haben sich danach zu orientieren.« Zu Vollzugsorganen beim Einzäunen; nicht modelliert.
* **OGH, RS0050072 (ECLI:AT:OGH0002:1987:RS0050072, zuletzt 21. 11. 2018):** »Wasserversorgungsanlagen werden im allgemeinen in Erfüllung von Aufgaben der Hoheitsverwaltung geführt. Dies trifft auf eine Gemeindewasserleitungsanlage zu, wenn die von der Gemeinde erlassene Wasserleitungsordnung mit Bescheid durchsetzbaren Anschlusszwang sowie Vorschreibung von Gebühren vorsieht und Verstöße als Verwaltungsübertretung ahndet.« Zum Charakter der Gemeindewasserleitung; für § 36 nur Einordnung, nicht modelliert.

## Annahmen

* Ob ein Wasserschutz- oder Schongebiet überhaupt besteht und was der Bescheid oder die Verordnung im Einzelnen anordnet, ist Eingabe. Die Verordnungen selbst sind nicht gelesen.
* Das WRG begründet in § 36 keinen Anschlusszwang: Es erlaubt ihn, und die näheren Regeln stehen im Landesrecht. Keine Pflicht folgt aus diesem Modul.

## Befunde

* **Befund in Alltagssprache (`wrg_entschaedigung34_faelle`):** Wer wegen eines Wasserschutzgebiets sein Grundstück nicht mehr so nutzen kann, wie es ihm zusteht, bekommt vom Wasserberechtigten eine angemessene Entschädigung; das gilt laut OGH auch bei Schutzgebieten durch Verordnung.
* **Befund in Alltagssprache (`wrg_einschraenkung35_grenzen`):** Zur Sicherung der künftigen Wasserversorgung dürfen fremde Rechte nur so weit beschränkt werden, als die Entschädigung dafür gesichert ist.

## Nicht modelliert

* @nicht-modelliert p34/abs1/satz3: Sollvorschrift, die Anordnungen gleichzeitig mit der Bewilligung zu treffen; ohne Rechtsfolge
* @nicht-modelliert p34/abs2/satz1: Verordnungsermächtigung; was anzeige-, bewilligungspflichtig oder verboten ist, steht in der Verordnung
* @nicht-modelliert p34/abs2/satz2: Befugnis, die Bewilligung an Gesichtspunkte zu binden
* @nicht-modelliert p34/abs2/satz3: Vorgabe der Abstufung in der Verordnung
* @nicht-modelliert p34/abs2/satz4: Grenze des Betretungsverbots durch reine Interessenabwägung ohne weitere Voraussetzung
* @nicht-modelliert p34/abs3: Verweis auf § 114 für anzeigepflichtige Maßnahmen
* @nicht-modelliert p34/abs5: Ersichtlichmachung der Beschränkungen im Grundbuch auf Antrag
* @nicht-modelliert p36/abs1/satz2: Überlassung der näheren Regeln an die Landesgesetzgebung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 37 WRG: Wasserschutz- und Schongebiete, Entschädigung, Sicherung der künftigen Versorgung, Anschlusszwang, Heilquellen | `wrg_entschaedigung34_faelle`, `wrg_einschraenkung35_grenzen`

namespace AustrianLawLean.WRG.Schutzgebiete34

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was § 34 (und über § 37 sinngemäß) schützt. -/
inductive Schutzgut where
  | wasserversorgung
  /-- Natürliche oder künstlich erschlossene Heilquelle oder Heilmoor. -/
  | heilquelleOderMoor
  | sonstiges
  deriving DecidableEq, Repr

/-- § 37: Die Bestimmungen des § 34 gelten für Heilquellen und Heilmoore sinngemäß.
    @key p37 -/
def schutzNach34 : Schutzgut → Bool
  | .wasserversorgung => true
  | .heilquelleOderMoor => true
  | .sonstiges => false

/-- Die Behörde, die ein Schutzgebiet durch Bescheid festlegt. -/
inductive Behoerde where
  /-- Die Behörde, die für die Bewilligung der Anlage zuständig ist. -/
  | bewilligungsbehoerde
  | bezirksverwaltungsbehoerde
  | landeshauptmann
  | bundesminister
  deriving DecidableEq, Repr

/-- § 34 Abs 1 Satz 1: die Bewilligungsbehörde der Anlage, bei nicht bewilligungspflichtigen Anlagen die Bezirksverwaltungsbehörde.
    @key p34/abs1/satz1 -/
def bescheidBehoerde (bewilligungspflichtigeAnlage : Bool) : Behoerde :=
  if bewilligungspflichtigeAnlage then .bewilligungsbehoerde else .bezirksverwaltungsbehoerde

/-- § 34 Abs 1 Satz 2: Der Betrieb bestehender Anlagen kann nur nach Anhörung der gesetzlichen Interessenvertretungen und nur im notwendigen Ausmaß eingeschränkt werden.
    @key p34/abs1/satz2 -/
def einschraenkungBestehenderZulaessig (angehoert : Bool) (nurImNotwendigenAusmass : Wertung) : Wertung :=
  (Wertung.ofBool angehoert).und nurImNotwendigenAusmass

/-- § 34 Abs 1 Satz 4: Eine Änderung der Anordnungen ist zulässig, wenn der Schutz sie gestattet oder erfordert.
    @key p34/abs1/satz4 -/
def aenderungZulaessig (schutzGestattet schutzErfordert : Wertung) : Wertung := schutzGestattet.oder schutzErfordert

/-- § 34 Abs 2a: Zuständig für die Schongebietsverordnung ist der Bundesminister bei länderübergreifender Regelung oder zusammen mit einer wasserwirtschaftlichen Rahmenverfügung, sonst der Landeshauptmann.
    @key p34/abs2a/satz1
    @key p34/abs2a/lita
    @key p34/abs2a/litb -/
def verordnungsbehoerde (laenderuebergreifend mitRahmenverfuegung : Bool) : Behoerde :=
  if laenderuebergreifend || mitRahmenverfuegung then .bundesminister else .landeshauptmann

/-- § 34 Abs 7: Die Verordnung vollzieht die Bezirksverwaltungsbehörde; braucht die Maßnahme noch eine weitere Bewilligung beim Landeshauptmann oder Bundesminister, ist diese Behörde zuständig.
    @key p34/abs7/satz1
    @key p34/abs7/satz2 -/
def vollziehung (weitereBewilligungBei : Option Behoerde) : Behoerde :=
  match weitereBewilligungBei with
  | some .landeshauptmann => .landeshauptmann
  | some .bundesminister => .bundesminister
  | _ => .bezirksverwaltungsbehoerde

/-- § 34 Abs 6: Parteistellung des Wasserversorgungsunternehmens oder der Gemeinde in behördlichen Verfahren über Maßnahmen, die die Versorgung beeinträchtigen können.
    @key p34/abs6 -/
def parteistellungVersorger (behoerdlichesVerfahren versorgerOderGemeinde : Bool) (kannBeeintraechtigen : Wertung) : Wertung :=
  (Wertung.ofBool (behoerdlichesVerfahren && versorgerOderGemeinde)).und kannBeeintraechtigen

/-- Ergebnis zur Entschädigung nach § 34 Abs 4. -/
inductive Entschaedigung where
  /-- Angemessene Entschädigung vom Wasserberechtigten (§ 117). -/
  | vomWasserberechtigten
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 34 Abs 4: Wer infolge der Anordnung (Bescheid oder Verordnung, OGH RS0132922) sein Grundstück, seine Anlage oder sein Nutzungsrecht nicht so nutzen kann, wie es ihm auf Grund bestehender Rechte zusteht. Freiwillig gegen Geld eingegangene Beschränkungen sind kein bestehendes Recht (RS0132924).
    @key p34/abs4 -/
def entschaedigung34 (durchBescheidOderVerordnung : Bool) (nutzungZustehend verhindert : Wertung) (freiwilligGegenGeld : Bool) : Entschaedigung :=
  match (Wertung.ofBool (durchBescheidOderVerordnung && !freiwilligGegenGeld)).und (nutzungZustehend.und verhindert) with
  | .ja => .vomWasserberechtigten
  | .nein => .keine
  | .offen => .offen

/-- § 35 Satz 1: Anordnungen zur Sicherung des künftigen Bedarfs sind nur möglich, wenn das Wasservorkommen geeignet und dafür erforderlich ist (nach Prüfung und Abwägung).
    @key p35/t1/satz1 -/
def anordnung35NichtAusgeschlossen (geeignet erforderlich abgewogen : Wertung) : Wertung := geeignet.und (erforderlich.und abgewogen)

/-- Wie weit fremde Rechte nach § 35 Satz 2 beschränkt werden dürfen. -/
inductive Einschraenkung where
  | imGanzen
  /-- Nur so weit, als die Entschädigung gesichert ist (Betrag in Cent). -/
  | nurImUmfang (gesichertCent : Nat)
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 35 Satz 2: Einschränkungen nur so weit, als die nach § 34 Abs 4 gebührende Entschädigung gesichert ist. Beträge in Cent.
    @key p35/t1/satz2 -/
def einschraenkung35 (gebuehrendCent gesichertCent : Nat) : Einschraenkung :=
  if gebuehrendCent ≤ gesichertCent then .imGanzen else if gesichertCent = 0 then .unzulaessig else .nurImUmfang gesichertCent

/-- § 35 Satz 3: Wer die Entschädigung übernommen hat, ist in allen das Vorkommen betreffenden Verfahren Partei.
    @key p35/t1/satz3 -/
def uebernehmerIstPartei (entschaedigungUebernommen verfahrenBetrifftVorkommen : Bool) : Bool := entschaedigungUebernommen && verfahrenBetrifftVorkommen

/-- Die Art der Verfügung zu eigenen Anlagen bei Anschlusszwang. -/
inductive EigeneAnlage where
  /-- Weiterbenutzung bestehender Anlagen: Einschränkung oder Auflassung wegen Gesundheitsgefahr. -/
  | weiterbenutzung (gesundheitGefaehrdet : Wertung)
  /-- Errichtung neuer Anlagen: Einschränkung, wenn der Bestand der öffentlichen Leitung wirtschaftlich bedroht sein könnte. -/
  | neueAnlage (bestandWirtschaftlichBedroht : Wertung)
  deriving DecidableEq, Repr

/-- § 36 Abs 1 Satz 1: Zur Wahrung der Interessen eines gemeinnützigen öffentlichen Versorgers kann die Errichtung eigener Anlagen eingeschränkt oder ihre Auflassung verfügt werden, wenn und insoweit (näheres Landesrecht). Das Ergebnis heißt nur: das WRG schließt es nicht aus.
    @key p36/abs1/satz1 -/
def einschraenkungNachWrgNichtAusgeschlossen (gemeinnuetzigOeffentlich : Bool) (a : EigeneAnlage) : Wertung :=
  (Wertung.ofBool gemeinnuetzigOeffentlich).und (match a with
    | .weiterbenutzung g => g
    | .neueAnlage b => b)

/-- Ergebnis zum Anschlusszwang gegenüber Bahnen. -/
inductive Eisenbahn where
  | ausgeschlossen
  | nichtAusgeschlossen
  /-- Keine Betriebswasserleitung einer öffentlichen Eisenbahn: Abs 2 regelt den Fall nicht. -/
  | nichtVonAbs2
  | offen
  deriving DecidableEq, Repr

/-- § 36 Abs 2: Gegenüber Betriebswasserleitungen öffentlicher Eisenbahnen Anschlusszwang nur, wenn und insoweit ihre Benutzung die Gesundheit gefährden könnte.
    @key p36/abs2 -/
def anschlusszwangEisenbahn (betriebswasserleitungOeffentlicherBahn : Bool) (gesundheitGefaehrdet : Wertung) : Eisenbahn :=
  if !betriebswasserleitungOeffentlicherBahn then .nichtVonAbs2
  else match gesundheitGefaehrdet with
    | .ja => .nichtAusgeschlossen
    | .nein => .ausgeschlossen
    | .offen => .offen

/-! ## Sätze -/

/-- Entschädigung: Bescheid und Verordnung; keine ohne verhinderte zustehende Nutzung oder bei bezahltem freiwilligem Verzicht. -/
theorem wrg_entschaedigung34_faelle :
    entschaedigung34 true .ja .ja false = .vomWasserberechtigten ∧ entschaedigung34 false .ja .ja false = .keine ∧
    entschaedigung34 true .nein .ja false = .keine ∧ entschaedigung34 true .ja .nein false = .keine ∧ entschaedigung34 true .ja .ja true = .keine ∧
    entschaedigung34 true .offen .ja false = .offen := by decide

/-- § 35: genau gedeckt im Ganzen, ein Cent weniger nur im Umfang, ohne Sicherung gar nicht. -/
theorem wrg_einschraenkung35_grenzen :
    einschraenkung35 1000 1000 = .imGanzen ∧ einschraenkung35 1000 999 = .nurImUmfang 999 ∧ einschraenkung35 1000 0 = .unzulaessig ∧
    einschraenkung35 0 0 = .imGanzen := by decide

/-- § 37 und die Schutzgüter; Behörden. -/
theorem wrg_behoerden_faelle :
    schutzNach34 .wasserversorgung = true ∧ schutzNach34 .heilquelleOderMoor = true ∧ schutzNach34 .sonstiges = false ∧
    bescheidBehoerde true = .bewilligungsbehoerde ∧ bescheidBehoerde false = .bezirksverwaltungsbehoerde ∧
    verordnungsbehoerde true false = .bundesminister ∧ verordnungsbehoerde false true = .bundesminister ∧ verordnungsbehoerde false false = .landeshauptmann ∧
    vollziehung none = .bezirksverwaltungsbehoerde ∧ vollziehung (some .landeshauptmann) = .landeshauptmann ∧
    vollziehung (some .bundesminister) = .bundesminister ∧ vollziehung (some .bezirksverwaltungsbehoerde) = .bezirksverwaltungsbehoerde := by decide

/-- Einschränkung, Parteistellung, Änderung und Anordnungen nach § 35. -/
theorem wrg_anordnung_faelle :
    einschraenkungBestehenderZulaessig true .ja = .ja ∧ einschraenkungBestehenderZulaessig false .ja = .nein ∧ einschraenkungBestehenderZulaessig true .nein = .nein ∧
    aenderungZulaessig .nein .ja = .ja ∧ aenderungZulaessig .nein .nein = .nein ∧ parteistellungVersorger true true .ja = .ja ∧
    parteistellungVersorger false true .ja = .nein ∧ parteistellungVersorger true false .ja = .nein ∧ anordnung35NichtAusgeschlossen .ja .nein .ja = .nein ∧
    anordnung35NichtAusgeschlossen .ja .ja .nein = .nein ∧ anordnung35NichtAusgeschlossen .ja .ja .ja = .ja ∧
    uebernehmerIstPartei true true = true ∧ uebernehmerIstPartei false true = false ∧ uebernehmerIstPartei true false = false := by decide

/-- § 36: Weiterbenutzung nur bei Gesundheitsgefahr, neue Anlagen nur bei Bedrohung des Bestands, nur für gemeinnützige öffentliche Versorger; Bahnen nur bei Gesundheitsgefahr. -/
theorem wrg_anschlusszwang_faelle :
    einschraenkungNachWrgNichtAusgeschlossen true (.weiterbenutzung .ja) = .ja ∧ einschraenkungNachWrgNichtAusgeschlossen true (.weiterbenutzung .nein) = .nein ∧
    einschraenkungNachWrgNichtAusgeschlossen true (.neueAnlage .ja) = .ja ∧ einschraenkungNachWrgNichtAusgeschlossen false (.neueAnlage .ja) = .nein ∧
    anschlusszwangEisenbahn true .ja = .nichtAusgeschlossen ∧ anschlusszwangEisenbahn true .nein = .ausgeschlossen ∧
    anschlusszwangEisenbahn false .ja = .nichtVonAbs2 ∧ anschlusszwangEisenbahn true .offen = .offen := by decide

end AustrianLawLean.WRG.Schutzgebiete34

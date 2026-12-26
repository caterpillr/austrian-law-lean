import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Autobahn, Autostraße und Freigabe des Pannenstreifens (§§ 44d, 46, 47 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 44d (`NOR40204112`) in Kraft ab
13. Juli 2018, § 46 (`NOR40214081`) in Kraft ab 1. Juni 2019, § 47 (`NOR40129736`) in Kraft ab 1. Jänner 2012.

* **Auf die Autobahn** dürfen nur Kraftfahrzeuge, die mindestens 60 km/h fahren können und schneller als 60 fahren dürfen. Fahrräder, Mopeds und Fußgänger dürfen nicht hinauf.
* **Verboten** sind Fahren gegen die Richtung, Umkehren, Rückwärtsfahren, Halten und Parken außerhalb gekennzeichneter Stellen und das Befahren des Pannenstreifens.
* **Bei einer Panne** gehört das Fahrzeug möglichst auf den Pannenstreifen. Kann es nicht ehestens weiterfahren, muss es unverzüglich über die nächste Abfahrt weg.
* **Rettungsgasse:** Sobald der Verkehr stockt, ist sie zu bilden, immer zwischen dem äußerst linken und dem Fahrstreifen daneben. Benützen dürfen sie nur Einsatzfahrzeuge, Straßendienst, Pannendienst und Leichenwagen.
* **Lastkraftfahrzeuge über 7,5 Tonnen** dürfen bei drei oder mehr Fahrstreifen nicht ganz links fahren.
* **Autostraßen** sind Vorrangstraßen; dort gelten mehrere dieser Regeln ebenso.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §46“, „StVO §47“, „StVO §44d“ und nach § 46 Abs 1 und 4; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Zu § 47 und § 44d fand sich kein eigener Rechtssatz.

* **OGH RS0123935** (`ECLI:AT:OGH0002:2008:RS0123935`): »Das Betreten der Autobahn, um Hilfe zu leisten, stellt keinen Fußgängerverkehr« im Sinn des § 46 Abs 1 dar.
* **OGH 2 Ob 85/72** (Dokumentnummer `JJR_19720706_OGH0002_0020OB00085_7200000_002`): Auch das Schieben eines liegen gebliebenen Fahrzeugs ist »nicht schlechthin« verbotener Fußgängerverkehr.
* **OGH 2 Ob 40/63** (Dokumentnummer `JJR_19630228_OGH0002_0020OB00040_6300000_001`): »Das Anhalten ist auch auf der Autobahn nicht verboten.« Verboten sind Halten und Parken.
* **VwGH 84/03/0367** (Dokumentnummern `JWR_1984030367_19860527X01` und `JWR_1984030367_19860527X02`): Für einen Verstoß gegen § 46 Abs 1 oder Abs 4 lit e muss niemand gefährdet worden sein. Die Autobahn zu betreten, um Beweise für ein Strafverfahren zu sichern, »ist nicht zulässig«.
* **VwGH 2005/02/0302** (Dokumentnummer `JWR_2005020302_20060224X02`): Wer ein defektes Fahrzeug abschleppt, muss die nächste Abfahrt nehmen, auch wenn das Gebrechen schon vor der Auffahrt bestand.

## Befunde

* **Nicht auf der Autobahn, obwohl sie 60 schaffen** (`autobahn_zufahrt_beispiele`): Fahrzeuge, die rechtlich nicht schneller als 60 fahren dürfen, sind ausgeschlossen.
* **Anhalten ja, Halten nein** (`autobahn_verbote_beispiele`): Wer im Stau steht oder wegen einer Panne stehen bleiben muss, verstößt nicht gegen das Halteverbot.
* **Pannenstreifen bei einer Panne** (`autobahn_verbote_beispiele`): Das Verbot, ihn zu befahren, nennt die Panne nicht als Ausnahme. § 46 Abs 3 verlangt aber, das Fahrzeug möglichst dort abzustellen; das Hinfahren ist deshalb erlaubt.
* **Rettungsgasse auch ohne Einsatzfahrzeug** (`rettungsgasse_beispiele`): Sie ist zu bilden, sobald der Verkehr stockt; ob Blaulicht zu sehen ist, spielt keine Rolle.
* **Für Autostraßen fehlt das Verbot des linken Fahrstreifens** (`autostrasse_beispiele`): § 47 verweist nicht auf § 46 Abs 2, 4a und 5. Das Lastwagenverbot ganz links gilt nach § 46 dort nicht.
* **Pannendienst darf die Rettungsgasse benützen**, die Rettung ohne Blaulicht nach dem Wortlaut nicht: Sie ist dann kein Einsatzfahrzeug.

## Auslegung

* **Betreten der Autobahn:** Neben den Fällen des Gesetzes lässt das Modell Hilfeleistung und das Schieben eines liegen gebliebenen Fahrzeugs zu (OGH). Beim Schieben gilt das nur „an sich“; das Ergebnis ist deshalb `offen`. Schreibt § 89 Abs 2 eine Warneinrichtung vor, darf man sie auch aufstellen; ist sie nicht vorgeschrieben, bleibt das Ergebnis `offen`. Ebenso `offen` ist, ob man nach einer Panne aussteigen darf, um zu
  telefonieren oder sich hinter die Leitschiene zu stellen: § 46 Abs 1 nennt das nicht, § 102 Abs 10 KFG setzt aber voraus, dass sich der Lenker nach einer Panne auch außerhalb des Fahrzeugs aufhält.
* **Verweis „sinngemäß“ in § 47:** Das Modell wendet auf Autostraßen genau die genannten Absätze an.

## Zeitlicher Bereich

* Ältere Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p44d/abs4: Aufzeichnung der Anzeigezeiten durch den Straßenerhalter; ohne Folge für Verkehrsteilnehmer.
* Warnkleidung und Warneinrichtung im Auto (§ 102 Abs 10 KFG): Kraftfahrrecht, hier nicht gerechnet. Der Lenker muss Warnkleidung tragen, wenn er die Warneinrichtung nach § 89 Abs 2 aufstellt oder sich nach einer Panne
  auf Autobahn oder Autostraße außerhalb des Fahrzeugs aufhält.
* Tempolimit auf Autobahnen: `StVO.Geschwindigkeit`. Vormerkung für Verstöße bei der Rettungsgasse: `FSG.Vormerksystem`. Mautpflicht: nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44d, 46, 47 StVO | `autobahn_verbote_beispiele`, `rettungsgasse_beispiele`, `autostrasse_beispiele`, `pannenstreifen_freigabe_beispiele`

namespace AustrianLawLean.StVO.Autobahn

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Wer auf die Autobahn darf (§ 46 Abs 1 und 2) -/

/-- Verkehrsteilnehmer. -/
inductive Teilnehmer where
  /-- Kraftfahrzeug: Bauartgeschwindigkeit in km/h und ob es schneller als 60 km/h fahren darf. -/
  | kraftfahrzeug (bauartKmh : Nat) (darfUeber60 : Bool)
  /-- Fahrzeug des Straßendienstes. -/
  | strassendienst
  /-- Fahrrad, Motorfahrrad, Fuhrwerk, Reiter, Viehtrieb, Fußgängerverkehr. -/
  | andererVerkehr
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 1 und 2: Darf der Teilnehmer die Autobahn benützen?
    * @key p46/abs1/satz1
    * @key p46/abs1/satz2 -/
def benuetzenErlaubt : Teilnehmer → Bool
  | .kraftfahrzeug kmh ueber60 => decide (60 ≤ kmh) && ueber60
  | .strassendienst => true
  | .andererVerkehr => false

/-- Wozu jemand die Autobahn zu Fuß betritt. -/
inductive Betretungsgrund where
  /-- Grenzabfertigung oder vordringliches Bedürfnis im Bereich eines Grenzübergangs oder einer Mautstelle (Satz 3). -/
  | grenzeOderMautstelle
  /-- Personen- oder Fahrzeugkontrolle im Bereich eines Kontrollplatzes (Z 1). -/
  | kontrollplatz
  /-- Verkehrszählung (Z 2). -/
  | verkehrszaehlung
  /-- Hilfe leisten (OGH RS0123935). -/
  | hilfeleistung
  /-- Ein liegen gebliebenes Fahrzeug schieben (OGH 2 Ob 85/72). -/
  | fahrzeugSchieben
  /-- Hinter dem eigenen liegen gebliebenen Fahrzeug eine Warneinrichtung aufstellen; `vorgeschrieben`: § 89 Abs 2 verlangt es (mehrspuriges Fahrzeug an unübersichtlicher Stelle, bei schlechter Sicht wegen der Witterung, in der Dämmerung oder bei Dunkelheit). -/
  | panneAbsichern (vorgeschrieben : Bool)
  /-- Nach einer Panne des eigenen Fahrzeugs aussteigen, um Hilfe zu rufen oder sich in Sicherheit zu bringen. -/
  | nachPanneAussteigen
  /-- Alles andere, etwa Beweise für ein Strafverfahren sichern (VwGH 84/03/0367) oder spazieren. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 3 und 4: Darf die Autobahn dazu betreten werden?
    * @key p46/abs1/satz3
    * @key p46/abs1/satz4
    * @key p46/abs1/z1
    * @key p46/abs1/z2 -/
def betretenErlaubt : Betretungsgrund → Wertung
  | .grenzeOderMautstelle | .kontrollplatz | .verkehrszaehlung | .hilfeleistung | .panneAbsichern true => ja
  | .fahrzeugSchieben | .panneAbsichern false | .nachPanneAussteigen => offen
  | .sonst => nein

/-- Befund: Mopeds und Fahrräder dürfen nicht auf die Autobahn, ebenso wenig Kraftfahrzeuge, die nicht schneller als 60 fahren dürfen. Helfen darf man zu Fuß, Beweise sichern nicht. -/
theorem autobahn_zufahrt_beispiele :
    benuetzenErlaubt (.kraftfahrzeug 130 true) = true ∧ benuetzenErlaubt (.kraftfahrzeug 60 true) = true ∧ benuetzenErlaubt (.kraftfahrzeug 59 true) = false ∧
    benuetzenErlaubt (.kraftfahrzeug 80 false) = false ∧ benuetzenErlaubt .strassendienst = true ∧ benuetzenErlaubt .andererVerkehr = false ∧
    betretenErlaubt .hilfeleistung = ja ∧ betretenErlaubt (.panneAbsichern true) = ja ∧ betretenErlaubt (.panneAbsichern false) = offen ∧ betretenErlaubt .fahrzeugSchieben = offen ∧ betretenErlaubt .nachPanneAussteigen = offen ∧ betretenErlaubt .sonst = nein ∧ betretenErlaubt .verkehrszaehlung = ja ∧
    betretenErlaubt .kontrollplatz = ja ∧ betretenErlaubt .grenzeOderMautstelle = ja := by
  decide

/-- § 46 Abs 2: Ist jemand richtig auf- oder abgefahren? Nur über gekennzeichnete Zu- und Abfahrten, ohne den Mittelstreifen zu befahren, und mit Benützung des Beschleunigungs- oder Verzögerungsstreifens, wo es
    einen gibt.
    * @key p46/abs2/satz1
    * @key p46/abs2/satz2
    * @key p46/abs2/satz3 -/
def aufOderAbfahrtRichtig (gekennzeichnet mittelstreifenBefahren streifenVorhanden streifenBenuetzt : Bool) : Bool :=
  gekennzeichnet && !mittelstreifenBefahren && (!streifenVorhanden || streifenBenuetzt)

/-- Was der Lenker nach einer Panne tun muss. -/
inductive Pannenpflicht where
  /-- Für die baldige Weiterfahrt sorgen; bis dahin möglichst auf dem Pannenstreifen stehen. -/
  | weiterfahrtErmoeglichen
  /-- Das Fahrzeug unverzüglich über die nächste Abfahrt entfernen. -/
  | naechsteAbfahrt
  deriving DecidableEq, Repr

/-- § 46 Abs 3: Pflicht nach einem Gebrechen. Kann das Fahrzeug die Fahrt nicht selbst ehestens fortsetzen, muss es über die nächste Abfahrt weg, auch beim gewerblichen Abschleppen (VwGH 2005/02/0302). `none`, wenn
    offen ist, ob es weiterfahren kann.
    * @key p46/abs3/satz1
    * @key p46/abs3/satz2
    * @key p46/abs3/satz3 -/
def nachPanne (kannEhestensWeiterfahren : Wertung) : Option Pannenpflicht :=
  match kannEhestensWeiterfahren with
  | ja => some .weiterfahrtErmoeglichen
  | nein => some .naechsteAbfahrt
  | offen => none

/-- Befund: Ein Fahrzeug, das seine Fahrt nicht ehestens fortsetzen kann, muss unverzüglich über die nächste Abfahrt von der Autobahn. -/
theorem panne_und_auffahrt_beispiele :
    nachPanne nein = some .naechsteAbfahrt ∧ nachPanne ja = some .weiterfahrtErmoeglichen ∧ nachPanne offen = none ∧
    aufOderAbfahrtRichtig true false true true = true ∧ aufOderAbfahrtRichtig true false true false = false ∧ aufOderAbfahrtRichtig true false false false = true ∧
    aufOderAbfahrtRichtig false false false true = false ∧ aufOderAbfahrtRichtig true true true true = false := by
  decide

/-! ## Verbote (§ 46 Abs 4 und 4a) -/

/-- Wessen Fahrzeug es ist. -/
inductive Halter where
  | strassendienst
  | strassenaufsicht
  | pannendienst
  /-- Arbeitsinspektionsorgan in Erfüllung seiner gesetzlichen Aufgaben. -/
  | arbeitsinspektion
  | privat
  deriving DecidableEq, Repr

/-- Was der Lenker auf der Autobahn tut. -/
inductive Handlung where
  /-- Gegen die Fahrtrichtung fahren (lit a). -/
  | gegenrichtung
  /-- Umkehren (lit b); `anGrenzeAngeordnet`: im Bereich eines Grenzübergangs auf Anordnung öffentlicher Organe. -/
  | umkehren (anGrenzeAngeordnet : Bool)
  /-- Betriebsumkehr befahren (lit c). -/
  | betriebsumkehr
  /-- Pannenstreifen befahren (lit d); `erlaubterAnlass`: Freigabe nach § 44d, Beschleunigen zum Wiedereinordnen oder Bilden der Rettungsgasse. -/
  | pannenstreifenBefahren (erlaubterAnlass : Bool)
  /-- Wegen eines Gebrechens auf den Pannenstreifen fahren, um das Fahrzeug dort abzustellen (Abs 3). -/
  | mitPanneAufPannenstreifen
  /-- Halten oder parken (lit e); `gekennzeichnet`: an einer durch Hinweiszeichen gekennzeichneten Stelle. -/
  | haltenOderParken (gekennzeichnet : Bool)
  /-- Anhalten, weil es die Verkehrslage oder ein wichtiger Umstand erzwingt; kein Fall der lit e. -/
  | erzwungenesAnhalten
  /-- Rückwärts fahren (lit f); `noetigBeiArbeitsfahrt`: bei einer Arbeitsfahrt nötig. -/
  | rueckwaerts (noetigBeiArbeitsfahrt : Bool)
  deriving DecidableEq, Repr

/-- § 46 Abs 4: Ist die Handlung verboten? `zeichenAnders`: Straßenverkehrszeichen oder Bodenmarkierungen ergeben etwas anderes; das zählt nur bei lit a und d. Mit einer Panne darf man auf den Pannenstreifen fahren, weil Abs 3 verlangt, das Fahrzeug möglichst dort
    abzustellen.
    * @key p46/abs4/satz1
    * @key p46/abs4/lita
    * @key p46/abs4/litb
    * @key p46/abs4/litc
    * @key p46/abs4/litd
    * @key p46/abs4/lite
    * @key p46/abs4/litf -/
def verboten (h : Halter) (zeichenAnders : Bool) : Handlung → Bool
  | .gegenrichtung => !zeichenAnders
  | .umkehren angeordnet => !angeordnet
  | .betriebsumkehr => h == .privat
  | .pannenstreifenBefahren anlass => !(h == .strassendienst || h == .strassenaufsicht || h == .pannendienst || anlass || zeichenAnders)
  | .haltenOderParken gekennzeichnet => !gekennzeichnet
  | .erzwungenesAnhalten | .mitPanneAufPannenstreifen => false
  | .rueckwaerts noetig => !(h == .strassendienst && noetig)

/-- § 46 Abs 4a: Ist das Befahren des äußerst linken Fahrstreifens verboten? Für Lastkraftfahrzeuge über 7,5 t, wenn die Richtungsfahrbahn mindestens drei Fahrstreifen hat; nicht, soweit es zum Einordnen nötig ist.
    * @key p46/abs4a -/
def linkerFahrstreifenVerboten (lastkraftfahrzeug : Bool) (gesamtgewichtKg fahrstreifen : Nat) (zumEinordnenNoetig : Wertung) : Wertung :=
  und (ofBool (lastkraftfahrzeug && decide (7500 < gesamtgewichtKg) && decide (3 ≤ fahrstreifen))) (nicht zumEinordnenNoetig)

/-- Befund: Anhalten im Stau ist erlaubt, Halten am Rand nicht. Mit einer Panne darf man auf den Pannenstreifen fahren. Umkehren ist auch dem Straßendienst verboten, nur die Betriebsumkehr nicht. Der Lkw darf bei drei Fahrstreifen nicht ganz links fahren. -/
theorem autobahn_verbote_beispiele :
    verboten .privat false .gegenrichtung = true ∧ verboten .privat true .gegenrichtung = false ∧ verboten .strassendienst false (.umkehren false) = true ∧
    verboten .privat false (.umkehren true) = false ∧ verboten .privat false .betriebsumkehr = true ∧ verboten .arbeitsinspektion false .betriebsumkehr = false ∧
    verboten .pannendienst false .betriebsumkehr = false ∧ verboten .privat false (.pannenstreifenBefahren false) = true ∧ verboten .privat false (.pannenstreifenBefahren true) = false ∧
    verboten .privat true (.pannenstreifenBefahren false) = false ∧ verboten .pannendienst false (.pannenstreifenBefahren false) = false ∧
    verboten .strassendienst false (.pannenstreifenBefahren false) = false ∧ verboten .strassenaufsicht false (.pannenstreifenBefahren false) = false ∧
    verboten .arbeitsinspektion false (.pannenstreifenBefahren false) = true ∧ verboten .privat true (.haltenOderParken false) = true ∧ verboten .privat false (.haltenOderParken true) = false ∧
    verboten .privat false .erzwungenesAnhalten = false ∧ verboten .privat false .mitPanneAufPannenstreifen = false ∧ verboten .strassendienst false (.rueckwaerts true) = false ∧ verboten .strassendienst false (.rueckwaerts false) = true ∧
    verboten .privat false (.rueckwaerts true) = true ∧
    linkerFahrstreifenVerboten true 7501 3 nein = ja ∧ linkerFahrstreifenVerboten true 7500 3 nein = nein ∧ linkerFahrstreifenVerboten true 40000 2 nein = nein ∧
    linkerFahrstreifenVerboten true 40000 4 ja = nein ∧ linkerFahrstreifenVerboten false 40000 3 nein = nein ∧ linkerFahrstreifenVerboten true 40000 3 offen = offen := by
  decide

/-- § 46 Abs 5: Dürfen Anlagen, aus denen Fahrzeuge ihren Antriebsstrom entnehmen (etwa Oberleitungen), an der Autobahn errichtet werden? Auf, über oder neben ihr nicht.
    * @key p46/abs5 -/
def fahrstromanlageErlaubt (aufUeberOderNebenAutobahn : Bool) : Bool := !aufUeberOderNebenAutobahn

/-! ## Rettungsgasse (§ 46 Abs 6) -/

/-- § 46 Abs 6: Zwischen welchen Fahrstreifen (von links gezählt) ist die Rettungsgasse zu bilden? Stockt der Verkehr und gibt es mindestens zwei Fahrstreifen, zwischen dem ersten und dem zweiten; `none`: keine Pflicht.
    * @key p46/abs6 -/
def rettungsgasse (verkehrStockt : Bool) (fahrstreifen : Nat) : Option (Nat × Nat) := if verkehrStockt && decide (2 ≤ fahrstreifen) then some (1, 2) else none

/-- Wer die Rettungsgasse benützen will. -/
inductive Gassenbenuetzer where
  | einsatzfahrzeug
  | strassendienst
  | pannendienst
  | leichenwagen
  /-- Alle anderen, auch Motorräder und Rettungsfahrzeuge ohne eingeschaltetes Signal. -/
  | andere
  deriving DecidableEq, Repr

/-- § 46 Abs 6 zweiter Halbsatz: Darf er sie benützen? -/
def gasseBenuetzen : Gassenbenuetzer → Bool
  | .einsatzfahrzeug | .strassendienst | .pannendienst | .leichenwagen => true
  | .andere => false

/-- Befund: Die Gasse liegt immer rechts vom äußerst linken Fahrstreifen, ob es zwei oder vier gibt. Bei nur einem Fahrstreifen oder fließendem Verkehr ist keine zu bilden. Motorräder dürfen nicht durch. -/
theorem rettungsgasse_beispiele :
    rettungsgasse true 2 = some (1, 2) ∧ rettungsgasse true 4 = some (1, 2) ∧ rettungsgasse true 1 = none ∧ rettungsgasse false 3 = none ∧
    gasseBenuetzen .einsatzfahrzeug = true ∧ gasseBenuetzen .strassendienst = true ∧ gasseBenuetzen .pannendienst = true ∧ gasseBenuetzen .leichenwagen = true ∧
    gasseBenuetzen .andere = false := by
  decide

/-! ## Autostraße (§ 47) -/

/-- Absätze des § 46. -/
inductive Absatz46 where
  | abs1
  | abs2
  | abs3
  | abs4
  | abs4a
  | abs5
  | abs6
  deriving DecidableEq, Repr

/-- § 47: Gilt der Absatz sinngemäß auch auf Autostraßen? Genannt sind Abs 1, 3, 4 und 6.
    * @key p47/t1 -/
def giltAufAutostrasse : Absatz46 → Bool
  | .abs1 | .abs3 | .abs4 | .abs6 => true
  | .abs2 | .abs4a | .abs5 => false

/-- Befund: Rettungsgasse, Halteverbot und das Verbot für Mopeds gelten auch auf Autostraßen. Das Verbot des linken Fahrstreifens für Lastkraftfahrzeuge hat der Gesetzgeber dort nicht angeordnet. -/
theorem autostrasse_beispiele :
    giltAufAutostrasse .abs1 = true ∧ giltAufAutostrasse .abs3 = true ∧ giltAufAutostrasse .abs4 = true ∧ giltAufAutostrasse .abs6 = true ∧
    giltAufAutostrasse .abs2 = false ∧ giltAufAutostrasse .abs4a = false ∧ giltAufAutostrasse .abs5 = false ∧
    fahrstromanlageErlaubt true = false ∧ fahrstromanlageErlaubt false = true := by
  decide

/-! ## Freigabe des Pannenstreifens (§ 44d) -/

/-- § 44d Abs 1: Darf der Straßenerhalter den Pannenstreifen freigeben? Auf einer verordneten Strecke, wenn der Verkehr schon beeinträchtigt ist oder die Freigabe nach dem Stand der Wissenschaft zweckmäßig ist, und nur,
    wenn der Pannenstreifen gefahrlos befahren werden kann.
    * @key p44d/abs1/satz1
    * @key p44d/abs1/z1
    * @key p44d/abs1/z2 -/
def freigabeZulaessig (streckeVerordnet : Bool) (beeintraechtigungEingetreten zweckmaessig gefahrlos : Wertung) : Wertung :=
  und (ofBool streckeVerordnet) (und (oder beeintraechtigungEingetreten zweckmaessig) gefahrlos)

/-- § 44d Abs 2 und 3: Darf der Lenker den Pannenstreifen befahren und dazu Randlinie und Sperrfläche überfahren? Nur solange und soweit die Freigabe durch Fahrstreifensignale (grüner Pfeil) angezeigt wird.
    * @key p44d/abs2/satz1
    * @key p44d/abs2/satz2
    * @key p44d/abs3 -/
def pannenstreifenBefahrbar (gruenerPfeilUeberPannenstreifen imFreigegebenenBereich : Bool) : Bool := gruenerPfeilUeberPannenstreifen && imFreigegebenenBereich

/-- Befund: Der Pannenstreifen darf bei Stau nur befahren werden, wenn das Signal darüber es anzeigt. -/
theorem pannenstreifen_freigabe_beispiele :
    freigabeZulaessig true ja nein ja = ja ∧ freigabeZulaessig true nein ja ja = ja ∧ freigabeZulaessig true nein nein ja = nein ∧ freigabeZulaessig true ja ja nein = nein ∧
    freigabeZulaessig false ja ja ja = nein ∧ freigabeZulaessig true ja nein offen = offen ∧
    pannenstreifenBefahrbar true true = true ∧ pannenstreifenBefahrbar false true = false ∧ pannenstreifenBefahrbar true false = false ∧
    verboten .privat false (.pannenstreifenBefahren (pannenstreifenBefahrbar true true)) = false ∧
    verboten .privat false (.pannenstreifenBefahren (pannenstreifenBefahrbar false true)) = true := by
  decide

end AustrianLawLean.StVO.Autobahn

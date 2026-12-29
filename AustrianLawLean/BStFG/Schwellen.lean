import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundes-Stiftungs- und Fondsgesetz 2015: Vermögensgrenzen, Prüfer, Aufsichtsorgan, Umwandlung und Auflösung

Fassung: RIS, Bundes-Stiftungs- und Fondsgesetz 2015 (Gesetzesnummer `20009435`), Gesamttext in Kraft am 29. Dezember 2026
(Abruf 29. 12. 2026, Gesamttext).
Fassung: § 2 (`NOR40178239`), seit 1. Jänner 2016
Fassung: § 8 (`NOR40178245`), seit 1. Jänner 2016
Fassung: § 19 (`NOR40178256`), seit 1. Jänner 2016
Fassung: § 20 (`NOR40189396`), seit 1. Jänner 2017 (Vorfassung bis 31. Dezember 2016)
Fassung: § 21 (`NOR40178258`), seit 1. Jänner 2016
Fassung: § 25 (`NOR40178262`), seit 1. Jänner 2016
Fassung: § 27 (`NOR40178264`), seit 1. Jänner 2016

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2016 (§ 32 Abs 1); es hat das Bundes-Stiftungs- und Fondsgesetz, BGBl. Nr. 11/1975, abgelöst.
Für Stiftungen, die vor dem Inkrafttreten errichtet wurden, gilt § 28 Abs 1 (Ausnahme von § 9). Bei § 20 wurden Abs 1, 3, 5 und 7 mit
Wirkung 1. Jänner 2017 geändert (§ 32 Abs 3). Der Schwellensatz des Abs 6 (Satz 1: „höher als 1 Million Euro“) lautet in der Fassung
2016 in allen drei Sätzen gleich (Vergleich der Texte). Die Beträge stehen
unmittelbar im Gesetz. Ob eine Verordnung sie ändert, ist nicht geprüft: der Text nennt für sie keine Verordnungsermächtigung;
§ 32 Abs 2 betrifft nur Verordnungen vor dem Inkrafttreten.

## Was der Text sagt

§ 2 Abs 1 Satz 2: Die Verwendung des Vermögens schadet der Stiftung nicht, „vorbehaltlich eines Ausschlusses in der Gründungserklärung (§ 7 Abs 2 Z 7)“,
„wenn sichergestellt ist, dass das verbleibende Vermögen 50.000 Euro zu keiner Zeit unterschreitet“.

§ 8 Abs 1 Z 3: Die Errichtung ist zulässig, wenn das Vermögen „mindestens 50.000 Euro beträgt, in vollem Umfang, sofort und unbelastet zur
Verfügung steht und bei Stiftungen zur dauernden Erfüllung des Zweckes dient“.

§ 19 Abs 2: Stiftungen und Fonds, deren „gewöhnliche Einnahmen oder gewöhnliche Ausgaben oder Ausschüttungen jährlich 1 Million Euro in zwei
aufeinanderfolgenden Jahren übersteigen“, müssen mindestens einen Prüfer haben.

§ 20 Abs 6: Der Vorstand hat ab dem folgenden Rechnungsjahr einen Jahresabschluss zu erstellen, wenn „die gewöhnlichen Ausgaben oder die
Ausschüttungen jährlich in zwei aufeinander folgenden Rechnungsjahren jeweils höher als 1 Million Euro sind“. Die Pflicht entfällt, sobald der
Schwellenwert in zwei aufeinanderfolgenden Rechnungsjahren nicht mehr überschritten wird.

§ 21 Abs 2: Ein Aufsichtsorgan ist zu bestellen, wenn (Z 1) die Ausschüttungen bei nicht operativen Tätigkeiten in zwei aufeinanderfolgenden
Jahren jährlich „10 Millionen Euro übersteigen“, oder (Z 2) die gewöhnlichen Einnahmen oder Ausgaben bei operativen Tätigkeiten in zwei
aufeinanderfolgenden Jahren jährlich 10 Millionen Euro übersteigen „und mehr als 40 Arbeitnehmer beschäftigt werden“, oder (Z 3) die Stiftung
einheitlich leitet AG oder GmbH und die Zahl der Arbeitnehmer der Stiftung und der Töchter „zusammen in Summe 300 übersteigt“.

§ 25 Abs 1: Eine Stiftung ist in einen Fonds umzuwandeln, wenn die Erträgnisse zur dauernden Erfüllung des Zweckes „nicht mehr ausreichen“, aber
die Verwendung des Vermögens den Zweck „durch mindestens fünf Jahre gewährleistet“, „sofern dem Gründerwillen nichts anderes entspricht“.

§ 27 Abs 1 Z 4: Auf Antrag aufzulösen ist eine Stiftung, wenn „das Vermögen bei Stiftungen 50.000 Euro unterschritten hat und kostendeckend im
Sinne des § 71 Abs. 2 der Insolvenzordnung, RGBl. Nr. 337/1914, ist“.

## Annahmen (Lesarten)

* **Beträge:** Der Wortlaut nennt Euro-Beträge, das Modell rechnet in Cent (ganze Zahlen). Die Schwelle ist 50.000 Euro = 5 000 000 Cent,
  1 Million Euro = 100 000 000 Cent, 10 Millionen Euro = 1 000 000 000 Cent.
* **„Übersteigen“ und „höher als“** sind strikt: Genau 1 Million Euro übersteigt nicht.
* **„Mindestens“** (§ 8 Abs 1 Z 3) ist inklusiv: Genau 50.000 Euro reichen.
* **Mehrere Arten je Jahr (§ 19 Abs 2, § 20 Abs 6):** Die Eingabe je Jahr ist der höchste der genannten Beträge (gewöhnliche Einnahmen und
  gewöhnliche Ausgaben, Ausschüttungen; bei § 20 Abs 6 nur gewöhnliche Ausgaben und Ausschüttungen). `gleicheArt` sagt, ob der höchste
  Betrag in beiden Jahren dieselbe Größe ist; bei gemischten Arten bleibt das Ergebnis über der Schwelle `offen`. Lesart: „oder“ heißt, dass eine dieser Größen je Jahr die Schwelle übersteigt. Die Eingabe muss in demselben Jahr gemessen sein.
* **„Hat unterschritten“** (§ 27 Abs 1 Z 4): Die Eingabe ist der niedrigste Vermögensstand, den die Stiftung je hatte. Dass sie irgendwann darunter war, genügt.
* **„Zu keiner Zeit“** (§ 2 Abs 1): eine Wertung `sichergestellt`, die der Aufrufer belegt; das Modell prüft den Verlauf nicht.
* **Arbeitnehmer** (§ 21 Abs 2 Z 2): Lesart Jahresdurchschnitt, weil § 21 Abs 4 die Zahl ausdrücklich nur für Z 3 regelt. Die Eingabe ist die
  Zahl, die der Aufrufer nach Z 2 zugrunde legt.
* **Einheitliche Leitung** (§ 21 Abs 2 Z 3 lit a): `leitung` ist eine Wertung, weil Abs 3 nur „jedenfalls dann“ eine Mehrheit des Rechts nennt.
* **Stiftung oder Fonds** (§ 2): eine Tatsache, Pflichtfeld `istStiftung`. Der Zusatz „bei Stiftungen“ (§ 8 Abs 1 Z 3) und Z 4 des § 27 gelten nur für Stiftungen.

## Rechtsprechung

Gesucht am 29. Dezember 2026 (RIS-Titelsuche und Normsuche). VwGH Ra 2020/01/0067 (27. 9. 2022) legt § 28 Abs 2 dritter Satz aus: Für ein
erst nach dem Inkrafttreten eingeleitetes Verfahren über eine vorher errichtete Stiftung gilt dieses Gesetz. Keine der modellierten
Schwellen betreffen, soweit nachgesehen, die übrigen VwGH-Entscheidungen 2022/01/0003, 2014/10/0028, 2014/01/0101, 2018/01/0332 und
2013/01/0098 (Landesgesetze oder das Gesetz von 1975) und OGH 2Ob37/18g (Privatstiftung nach dem PSG). OGH 5Ob94/22t (20. 9. 2022)
betrifft die Kollisionskuratel und § 15 Abs 1, nicht § 27. OLG Wien 48Ra79/25h (27. 11. 2025) betrifft § 21 Abs 7, 9 und 10 und ist nur
als Fundstelle genannt. Ein Rechtssatz wird in diesem Modul nicht angeführt.

## Befunde

* Eine Stiftung mit einem Vermögen unter 50.000 Euro kann nicht errichtet werden, auch wenn alle anderen Voraussetzungen erfüllt sind (Satz `knapp_unter_50000`).
* Die 50.000-Euro-Grenze für das Vermögen gilt doppelt, mit verschiedener Richtung: bei der Errichtung „mindestens“, bei der Auflösung „unterschritten“.
  Genau 50.000 Euro erfüllen die Errichtung (Satz `genau_50000_reicht`); eine Stiftung, deren Tiefstwert nicht unter 50.000 Euro lag, wird nicht nach Z 4 aufgelöst (Satz `nie_unter_50000_keine_aufloesung`).
* Eine Prüferpflicht nach § 19 Abs 2 entsteht erst, wenn beide aufeinanderfolgenden Jahre die Schwelle übersteigen: ein Jahr allein genügt nicht (Satz `ein_jahr_genuegt_nicht_pruefer`).
* Das Aufsichtsorgan nach § 21 Abs 2 Z 3 entfällt bei höchstens 300 Arbeitnehmern (feststehend), unabhängig von der Leitung.
* § 25 Abs 1 setzt eine Frist von mindestens fünf Jahren für die Verwendung des Vermögens voraus; ein Jahr weniger macht die Umwandlung nach Abs 1 nicht nötig (Satz `vier_jahre_keine_umwandlungspflicht`).

## Nicht modelliert

* § 1 (Anwendungsbereich, Interessenbereich eines Bundeslandes), § 2 Abs 2 bis 4 (Kirchen, Zwecke): Eingaben, nicht als Rechtsbegriffe modelliert.
* § 2 Abs 1 Satz 2 bei Verwendung über den Zweck hinaus: nur die Wertung `sichergestellt`, keine Berechnung des Vermögensverlaufs.
* § 7 (Gründungserklärung, Inhalt): Der Ausschluss des § 7 Abs 2 Z 7 ist nur Eingabe in § 2.
* § 8 Abs 2 (Sacheinlagen: Bestätigung des Wirtschaftsprüfers): nicht modelliert; das Vermögen gilt als Eingabe bereits nachgewiesen.
* § 8 Abs 1 Z 4 und Z 5 (Vermögensbindung für gemeinnützige Zwecke, Anlage nach § 446 ASVG): Wertungen, nicht als Schwelle berechnet.
* § 9 und § 10 (Anzeige, Frist von sechs Wochen beim Finanzamt, Bescheid der Behörde): Fristen mit Verweis auf § 41 BAO und Verbesserungsaufträge; die Verschiebung ist im Gesetz nicht geregelt und wird nicht gerechnet.
* § 20 Abs 1 und 7 (Fristen von fünf und neun Monaten nach dem Rechnungsjahr): nicht gerechnet, weil die Verschiebung von Fristenden im Gesetz nicht steht (offen); Fassung 2017 ist geändert.
* § 20 Abs 2 bis 5 und 8 (Prüfung innerhalb von vier Monaten, Mängelbeseitigung in sechs Monaten, Übermittlung an das Register): Fristen ohne Rechtsfolge bei Ablauf im Gesetz.
* § 21 Abs 5 (Frist von sechs Monaten für die Bestellung eines Aufsichtsorgans durch den Kurator): nicht gerechnet, aus demselben Grund.
* § 25 Abs 4 und § 27 Abs 6 bis 7 (Eintragung im Register, Gläubigeraufruf mit Frist von einem Monat nach Veröffentlichung): Frist nicht gerechnet (Verschiebung offen).
* § 28 Abs 2 (Satzungsänderung binnen 24 Monaten ab 1. Jänner 2016): abgelaufen; nicht modelliert.
* § 28 Abs 2 Satz 3 (für beim Inkrafttreten anhängige Verfahren und für anhängige Verfahren über die Errichtung von Stiftungen oder Fonds
  von Todes wegen, die vorher letztwillig angeordnet wurden, gilt das Gesetz von 1975; in der Fassung bis 31. Dezember 2016 für jede so
  angeordnete Stiftung von Todes wegen): nur die Eingabe `altesRecht` in `errichtungsvermoegenAm`, deren Inhalt das Modell nicht prüft.
* § 18 Abs 1 (mindestens zwei Rechnungsprüfer, wenn kein Prüfer nach § 19 Abs 2 zu bestellen ist): nicht modelliert. Der Zusammenhang mit § 19 Abs 2 bleibt offen, wo dort nur ein Jahr über der Schwelle liegt.
* §§ 11 bis 12 (Änderung der Gründungserklärung, Zweckänderung, Errichtung von Todes wegen), § 13 (Kurator), § 14 (Behörde: Landeshauptmann, Bundesministerium, Verwaltungsgerichte), § 15 (Aufsicht), § 16 und § 17 (Organe, Vorstand mit mindestens zwei Personen), § 22 und § 23 (Register): keine Schwelle und keine Frist, die hier gerechnet wird.
* § 29 (Vollziehung) und § 30 (Verweisungen): nicht modelliert.
* Verfahren vor der Behörde und Rechtsschutz (§§ 13 bis 15, 21 bis 24): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 8, 19, 20, 21, 25, 27 Bundes-Stiftungs- und Fondsgesetz 2015 (BStFG) | `knapp_unter_50000`, `ein_jahr_genuegt_nicht`, `z3_bis_300_nein`, `vier_jahre_keine_umwandlungspflicht`

namespace AustrianLawLean.BStFG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- 50.000 Euro in Cent (§ 2 Abs 1, § 8 Abs 1 Z 3, § 27 Abs 1 Z 4). -/
def grenzeStiftungCent : Nat := 5000000

/-- 1 Million Euro in Cent (§ 19 Abs 2, § 20 Abs 6). -/
def grenzePruefungCent : Nat := 100000000

/-- 10 Millionen Euro in Cent (§ 21 Abs 2 Z 1 und 2). -/
def grenzeAufsichtCent : Nat := 1000000000

/-- § 8 Abs 1 Z 3: Vermögen mindestens 50.000 Euro, sofort und unbelastet verfügbar, bei Stiftungen dauerhaft dem Zweck gewidmet.
    Der Zusatz „bei Stiftungen“ gilt nicht für Fonds, dort zählt nur die Verfügbarkeit.
    @key 20009435/p8/abs1/z3
    @nicht-modelliert 20009435/p8/abs1/z1: Gründungserklärung nach § 7 und Prüfung durch das Finanzamt (§ 9); Verfahren, keine Schwelle
    @nicht-modelliert 20009435/p8/abs1/z2: Gemeinnützigkeit oder Mildtätigkeit nach §§ 35, 37 BAO; Eingabe
    @nicht-modelliert 20009435/p8/abs1/z4: Vermögensbindung bei Wegfall des Zwecks; Eingabe, keine Schwelle
    @nicht-modelliert 20009435/p8/abs1/z5: Anlage nach § 446 ASVG, sofern der Gründer nichts anderes bestimmt; Eingabe
    @nicht-modelliert 20009435/p8/abs2: Sacheinlagen mit Bestätigung; das Vermögen gilt als Eingabe nachgewiesen -/
def errichtungsvermoegen (istStiftung : Bool) (vermoegenCent : Nat) (verfuegbar dauerhaft : Wertung) : Wertung :=
  if vermoegenCent < grenzeStiftungCent then nein
  else und verfuegbar (if istStiftung then dauerhaft else ja)

/-- Geltungsbeginn des Gesetzes (§ 32 Abs 1). Errichtungen davor richten sich nach § 28 Abs 1 und sind hier nicht geprüft.
    -/
def geltungsbeginn : Datum := ⟨2016, 1, 1⟩

/-- § 8 Abs 1 Z 3 für eine Errichtung am Tag `tag`: vor dem 1. Jänner 2016 `offen`. `altesRecht` sagt, ob nach § 28 Abs 2 Satz 3 das
    Gesetz von 1975 gilt (anhängiges Verfahren beim Inkrafttreten; Errichtung von Todes wegen, die vorher letztwillig angeordnet wurde,
    siehe Kopf); steht das nicht auf `nein`, bleibt das Ergebnis `offen`.
    @key 20009435/p8/abs1/z3 -/
def errichtungsvermoegenAm (tag : Datum) (altesRecht : Wertung) (istStiftung : Bool) (vermoegenCent : Nat)
    (verfuegbar dauerhaft : Wertung) : Wertung :=
  if Datum.lt tag geltungsbeginn then offen
  else match altesRecht with
    | nein => errichtungsvermoegen istStiftung vermoegenCent verfuegbar dauerhaft
    | _ => offen

/-- Satz: Unter 50.000 Euro ist die Errichtung nicht zulässig, auch wenn Verfügbarkeit und Zweck feststehen.
    @key 20009435/p8/abs1/z3 -/
theorem knapp_unter_50000 (istStiftung : Bool) (v : Nat) (h : v < grenzeStiftungCent) (verfuegbar dauerhaft : Wertung) :
    errichtungsvermoegen istStiftung v verfuegbar dauerhaft = nein := by
  simp [errichtungsvermoegen, h]

/-- Beispiel: 49 999,99 Euro. -/
example : errichtungsvermoegen true 4999999 ja ja = nein := knapp_unter_50000 true 4999999 (by decide) ja ja

/-- Satz: Genau 50.000 Euro genügen (mindestens), wenn Verfügbarkeit und Zweck feststehen.
    @key 20009435/p8/abs1/z3 -/
theorem genau_50000_reicht : errichtungsvermoegen true 5000000 ja ja = ja := by
  decide

/-- Beispiel (nicht leer): Ein Fonds mit 60.000 Euro, sofort verfügbar, ohne Zweckbindung: `ja`. -/
example : errichtungsvermoegen false 6000000 ja offen = ja := by
  decide

/-- Verwendungsklausel, falls Vermögen verwendet wird (§ 2 Abs 1 Satz 2): `ja` nur ohne Ausschluss in der Gründungserklärung und bei
    sichergestelltem Vermögen; sonst `offen`, denn der Text ordnet für den Ausschlussfall keine Folge an.
    `ausschluss` ist § 7 Abs 2 Z 7, `sichergestellt` die Wertung zu „zu keiner Zeit“. -/
def verwendungUnschaedlich (ausschluss sichergestellt : Wertung) : Wertung :=
  match ausschluss, sichergestellt with
  | nein, ja => ja
  | _, _ => offen

/-- § 2 Abs 1 Satz 2: Die Verwendung schadet der Stiftung nicht. `verwendet` ist die Tatsache, ob Vermögen verwendet wird
    (ohne Verwendung schadet nichts). `ja` heißt: die Stiftung bleibt eine Stiftung.
    @key 20009435/p2/abs1/satz2
    @nicht-modelliert 20009435/p2/abs1/satz1: Begriff der Stiftung nach dem Zweck; Eingabe, nicht modelliert
    @nicht-modelliert 20009435/p2/abs2: Kirchen und Religionsgesellschaften; Eingabe, keine Schwelle
    @nicht-modelliert 20009435/p2/abs3: Gemeinnützigkeit nach § 35 BAO; Begriff nicht modelliert
    @nicht-modelliert 20009435/p2/abs4: Mildtätigkeit nach § 37 BAO; Begriff nicht modelliert -/
def stiftungBleibt (verwendet ausschluss sichergestellt : Wertung) : Wertung :=
  oder (nicht verwendet) (verwendungUnschaedlich ausschluss sichergestellt)

/-- Beispiel (nicht leer): Ohne Verwendung bleibt die Stiftung auch bei Ausschluss. -/
example : stiftungBleibt nein ja nein = ja := by
  decide

/-- Beispiel (nicht leer): Bei einem Ausschluss in der Gründungserklärung sagt der Text nicht, was die Verwendung bewirkt. -/
example : stiftungBleibt ja ja ja = offen := by
  decide

/-- Schwelle für zwei aufeinanderfolgende Jahre, jeweils „übersteigen“ (strikt). `ja` heißt: die Schwelle ist in beiden Jahren überschritten.
    Ein Jahr allein genügt nicht; die Folgeprüfung über weitere Jahre bleibt `offen`, weil der Text sie nicht ausschließt.
    @key 20009435/p19/abs2 -/
def schwelleZweiJahre (grenze : Nat) (gleicheArt : Wertung) (jahr1 jahr2 : Nat) : Wertung :=
  if grenze < jahr1 ∧ grenze < jahr2 then (match gleicheArt with | ja => ja | _ => offen) else offen

/-- § 19 Abs 2: Prüferpflicht bei mehr als 1 Million Euro je Jahr in zwei aufeinanderfolgenden Jahren (Eingabe: höchster Betrag je Jahr).
    @key 20009435/p19/abs2
    @nicht-modelliert 20009435/p19/abs1: Prüfer freiwillig; kein Ergebnis
    @nicht-modelliert 20009435/p19/abs3: Bestellung durch Aufsichtsorgan, Kurator oder Gründer; Verfahren
    @nicht-modelliert 20009435/p19/abs4: Dreiervorschlag des Vorstands; Verfahren
    @nicht-modelliert 20009435/p19/abs5: Qualifikation und Befangenheit des Prüfers (§ 271 UGB); Eingabe
    @nicht-modelliert 20009435/p19/abs6: Ausschluss als Prüfer nach fünf Bestätigungsvermerken; Tatsache, nicht gerechnet -/
def pruefpflicht (gleicheArt : Wertung) (hoechsterBetragJahr1 hoechsterBetragJahr2 : Nat) : Wertung :=
  schwelleZweiJahre grenzePruefungCent gleicheArt hoechsterBetragJahr1 hoechsterBetragJahr2

/-- § 20 Abs 6: Jahresabschluss ab dem folgenden Rechnungsjahr bei höher als 1 Million Euro in zwei aufeinanderfolgenden Rechnungsjahren
    (gewöhnliche Ausgaben oder Ausschüttungen). Satz 3: Wird die Schwelle in zwei aufeinanderfolgenden Rechnungsjahren nicht mehr
    überschritten, entfällt die Pflicht (`nein` für das folgende Jahr). Ein Jahr darüber und eines darunter: `offen`, weil eine
    frühere Pflicht fortwirken kann. Abs 6 ist in § 32 Abs 3 nicht genannt: Lesart „seit 2016 unverändert“.
    @key 20009435/p20/abs6/satz1
    @key 20009435/p20/abs6/satz3
    @nicht-modelliert 20009435/p20/abs6/satz2: sinngemäße Anwendung von Bestimmungen des UGB; kein Rechenergebnis
    @nicht-modelliert 20009435/p20/abs1: Frist von fünf Monaten nach dem Rechnungsjahr; nicht gerechnet, die Verschiebung steht nicht im Text (offen)
    @nicht-modelliert 20009435/p20/abs2: Prüfung innerhalb von vier Monaten; Frist ohne Rechtsfolge im Text
    @nicht-modelliert 20009435/p20/abs3: Inhalt des Prüfberichts und Bestätigungsvermerk
    @nicht-modelliert 20009435/p20/abs4: Mängelbeseitigung und Überwachung durch das Aufsichtsorgan; Verfahren
    @nicht-modelliert 20009435/p20/abs5: Abberufung bei groben Pflichtverletzungen (Frist sechs Monate); Verfahren
    @nicht-modelliert 20009435/p20/abs7: Übermittlung binnen neun Monaten; Frist nicht gerechnet (offen)
    @nicht-modelliert 20009435/p20/abs8: Übermittlung an das Register; kein Ergebnis -/
def jahresabschlussPflicht (gleicheArt : Wertung) (ausgabenOderAusschuettungJahr1 ausgabenOderAusschuettungJahr2 : Nat) : Wertung :=
  if ausgabenOderAusschuettungJahr1 ≤ grenzePruefungCent ∧ ausgabenOderAusschuettungJahr2 ≤ grenzePruefungCent then nein
  else schwelleZweiJahre grenzePruefungCent gleicheArt ausgabenOderAusschuettungJahr1 ausgabenOderAusschuettungJahr2

/-- Satz (§ 20 Abs 6 Satz 3): Liegen zwei aufeinanderfolgende Rechnungsjahre nicht über der Schwelle, besteht für das folgende Jahr
    keine Pflicht.
    @key 20009435/p20/abs6/satz3 -/
theorem zwei_jahre_darunter_kein_abschluss (w : Wertung) (j1 j2 : Nat) (h1 : j1 ≤ grenzePruefungCent) (h2 : j2 ≤ grenzePruefungCent) :
    jahresabschlussPflicht w j1 j2 = nein := by
  simp [jahresabschlussPflicht, h1, h2]

/-- Beispiele (nicht leer): zwei Jahre darunter, zwei Jahre darüber. -/
example : jahresabschlussPflicht ja 90000000 100000000 = nein ∧ jahresabschlussPflicht ja 120000000 120000000 = ja := by
  decide

/-- Satz: Ein Jahr über 1 Million Euro reicht für den Jahresabschluss nach § 20 Abs 6 nicht; das zweite Jahr muss auch darüber liegen.
    @key 20009435/p20/abs6/satz1 -/
theorem ein_jahr_genuegt_nicht : jahresabschlussPflicht ja 100000001 100000000 = offen := by
  decide

/-- Satz: Genau 1 Million Euro übersteigt die Schwelle nicht (`höher als`).
    @key 20009435/p19/abs2 -/
theorem genau_eine_million_nicht_ueber : pruefpflicht ja 100000000 100000001 = offen := by
  decide

/-- Satz: Ein einzelnes Jahr über 1 Million Euro genügt für die Prüferpflicht nach § 19 Abs 2 nicht (Befund zu § 19).
    @key 20009435/p19/abs2 -/
theorem ein_jahr_genuegt_nicht_pruefer (w : Wertung) (j1 j2 : Nat) (h : j2 ≤ grenzePruefungCent) :
    pruefpflicht w j1 j2 = offen := by
  have h' : ¬ grenzePruefungCent < j2 := by omega
  simp [pruefpflicht, schwelleZweiJahre, h']

/-- Beispiel: zweites Jahr genau 1 Million Euro. -/
example : pruefpflicht ja 100000001 100000000 = offen := ein_jahr_genuegt_nicht_pruefer ja _ _ (by decide)

/-- § 21 Abs 2 Z 1: Ausschüttungen bei nicht operativen Tätigkeiten über 10 Millionen Euro in zwei aufeinanderfolgenden Jahren.
    @key 20009435/p21/abs2/z1 -/
def aufsichtZ1 (ausschuettungJahr1 ausschuettungJahr2 : Nat) : Wertung :=
  schwelleZweiJahre grenzeAufsichtCent ja ausschuettungJahr1 ausschuettungJahr2

/-- § 21 Abs 2 Z 2: Einnahmen oder Ausgaben bei operativen Tätigkeiten über 10 Millionen Euro in zwei aufeinanderfolgenden Jahren
    und mehr als 40 Arbeitnehmer. Lesart: Arbeitnehmerzahl als Jahresdurchschnitt (Kopf). Bei höchstens 40 Arbeitnehmern ist Z 2 ausgeschlossen (`nein`).
    @key 20009435/p21/abs2/z2 -/
def aufsichtZ2 (gleicheArt : Wertung) (betragJahr1 betragJahr2 arbeitnehmer : Nat) : Wertung :=
  if 40 < arbeitnehmer then schwelleZweiJahre grenzeAufsichtCent gleicheArt betragJahr1 betragJahr2 else nein

/-- § 21 Abs 2 Z 3: einheitliche Leitung einer AG oder GmbH und mehr als 300 Arbeitnehmer in Summe mit den Töchtern.
    Bei höchstens 300 Arbeitnehmern ist Z 3 ausgeschlossen (`nein`), sonst entscheidet die Wertung der Leitung.
    @key 20009435/p21/abs2/z3 -/
def aufsichtZ3 (leitung : Wertung) (arbeitnehmerSumme : Nat) : Wertung :=
  if arbeitnehmerSumme ≤ 300 then nein else leitung

/-- § 21 Abs 2: Aufsichtsorgan zu bestellen, wenn eine der drei Ziffern zutrifft. Keine Ziffer sicher, aber eine offen: `offen`.
    @key 20009435/p21/abs2
    @nicht-modelliert 20009435/p21/abs1: Gründer können ein Aufsichtsorgan vorsehen; Gestaltung, kein Ergebnis
    @nicht-modelliert 20009435/p21/abs3: Einheitliche Leitung als Begriff; Eingabe `leitung`, nicht berechnet
    @nicht-modelliert 20009435/p21/abs4: Arbeitnehmerzahl an den Monatsletzten; Eingabe, Lesart in Z 2
    @nicht-modelliert 20009435/p21/abs5: Bestellung durch den Kurator nach sechs Monaten; Frist nicht gerechnet
    @nicht-modelliert 20009435/p21/abs6: Zusammensetzung des Aufsichtsorgans (mindestens drei Personen); Eingabe
    @nicht-modelliert 20009435/p21/abs7: Abberufung des Aufsichtsorgans durch den Vorstand; Verfahren
    @nicht-modelliert 20009435/p21/abs8: Mitteilung an das Stiftungs- und Fondsregister; kein Ergebnis
    @nicht-modelliert 20009435/p21/abs9: Aufgaben des Aufsichtsorgans (Kontrolle, Überwachung); Verfahren
    @nicht-modelliert 20009435/p21/abs10: Auskunfts- und Einsichtsrecht; Verweis auf das Aktiengesetz
    @nicht-modelliert 20009435/p21/abs11: halbjährliche Sitzung und Geschäftsordnung; Verfahren
    @nicht-modelliert 20009435/p21/abs12: Verweis auf das Arbeitsverfassungsgesetz und das Privatstiftungsgesetz; kein Ergebnis -/
def aufsichtsorganPflicht (z1 z2 z3 : Wertung) : Wertung :=
  oder (oder z1 z2) z3

/-- Beispiel (nicht leer): Z 1 erfüllt, Z 2 offen, Z 3 bei 250 Arbeitnehmern ausgeschlossen: Ein Aufsichtsorgan ist zu bestellen. -/
example : aufsichtsorganPflicht (aufsichtZ1 1000000001 1000000001) offen (aufsichtZ3 ja 250) = ja := by
  decide

/-- Satz: Bei höchstens 40 Arbeitnehmern ist Z 2 ausgeschlossen, egal wie hoch die Beträge sind (Schwelle des Gesetzes: mehr als 40).
    @key 20009435/p21/abs2/z2 -/
theorem z2_bis_40_nein (g : Wertung) (b1 b2 n : Nat) (h : n ≤ 40) : aufsichtZ2 g b1 b2 n = nein := by
  unfold aufsichtZ2
  split <;> first | rfl | (exfalso; omega)

/-- Satz: Bei höchstens 300 Arbeitnehmern kann Z 3 nicht die Pflicht begründen, egal wie die Leitung ist.
    @key 20009435/p21/abs2/z3 -/
theorem z3_bis_300_nein (leitung : Wertung) (n : Nat) (h : n ≤ 300) : aufsichtZ3 leitung n = nein := by
  simp [aufsichtZ3, h]

/-- § 25 Abs 1: Umwandlung in einen Fonds, wenn die Erträge nicht mehr ausreichen, die Verwendung des Vermögens den Zweck mindestens
    fünf Jahre (60 Monate) sichert und der Gründerwille nicht anders ist. Weniger als 60 Monate und Fonds (`istStiftung = false`):
    `nein` für Abs 1.
    @key 20009435/p25/abs1
    @nicht-modelliert 20009435/p25/abs2: Form der Umwandlung durch Änderung der Gründungserklärung; Verfahren
    @nicht-modelliert 20009435/p25/abs3: Umwandlung nach der Gründungserklärung; Eingabe, nicht berechnet
    @nicht-modelliert 20009435/p25/abs4: Eintragung im Register; kein Ergebnis -/
def umwandlungspflichtAbs1 (istStiftung : Bool) (ertraegeReichenNicht : Wertung) (monateGesichert : Nat)
    (gruenderwilleAnders : Wertung) : Wertung :=
  if !istStiftung || decide (monateGesichert < 60) then nein
  else und ertraegeReichenNicht (nicht gruenderwilleAnders)

/-- Satz: Weniger als fünf Jahre (60 Monate) Sicherung reichen für die Umwandlungspflicht nach Abs 1 nicht.
    @key 20009435/p25/abs1 -/
theorem vier_jahre_keine_umwandlungspflicht (s : Bool) (e g : Wertung) (m : Nat) (h : m < 60) :
    umwandlungspflichtAbs1 s e m g = nein := by
  simp [umwandlungspflichtAbs1, h]

/-- Beispiel: 48 Monate. -/
example : umwandlungspflichtAbs1 true ja 48 nein = nein := vier_jahre_keine_umwandlungspflicht true ja nein 48 (by decide)

/-- § 27 Abs 1 Z 4: Auflösung auf Antrag, wenn das Vermögen einer Stiftung (nicht eines Fonds) unter 50.000 Euro gesunken ist
    und die Stiftung kostendeckend im Sinne des § 71 Abs 2 IO ist. `tiefstwertCent` ist der niedrigste Stand, den das Vermögen je hatte
    (Lesart zu „hat unterschritten“). Lag der Tiefstwert nicht unter 50.000 Euro, ist Z 4 `nein`.
    @key 20009435/p27/abs1/z4
    @nicht-modelliert 20009435/p27/abs1/z1: Ablauf der Dauer eines Fonds; Tatsache, nicht gerechnet
    @nicht-modelliert 20009435/p27/abs1/z2: Zweck nicht mehr erreichbar; Wertung, nicht modelliert
    @nicht-modelliert 20009435/p27/abs1/z3: Widerruf der Gründung durch den Gründer; Eingabe
    @nicht-modelliert 20009435/p27/abs2: Mitteilung der Voraussetzung an die Behörde; Verfahren
    @nicht-modelliert 20009435/p27/abs3: Auflösung von Amts wegen (Strafgesetz, Zweck, § 28); Verfahren
    @nicht-modelliert 20009435/p27/abs4: Parteistellung der Finanzprokuratur; Verfahren
    @nicht-modelliert 20009435/p27/abs5: Abwicklung nach der Gründungserklärung; Eingabe
    @nicht-modelliert 20009435/p27/abs6: Eintragung im Register; kein Ergebnis
    @nicht-modelliert 20009435/p27/abs7: Gläubigeraufruf mit Frist von einem Monat nach Veröffentlichung; Frist nicht gerechnet (offen), Letztbegünstigter nicht modelliert -/
def aufloesungZ4 (istStiftung : Bool) (tiefstwertCent : Nat) (kostendeckend : Wertung) : Wertung :=
  if !istStiftung then nein
  else if grenzeStiftungCent ≤ tiefstwertCent then nein
  else kostendeckend

/-- Satz: Eine Stiftung, deren Tiefstwert nicht unter 50.000 Euro lag, wird nach Z 4 nicht aufgelöst (`nein`), gleich wie kostendeckend sie ist.
    @key 20009435/p27/abs1/z4 -/
theorem nie_unter_50000_keine_aufloesung (t : Nat) (h : grenzeStiftungCent ≤ t) (k : Wertung) :
    aufloesungZ4 true t k = nein := by
  simp [aufloesungZ4, h]

/-- Beispiel: Tiefstwert genau 50 000 Euro. -/
example : aufloesungZ4 true 5000000 ja = nein := nie_unter_50000_keine_aufloesung 5000000 (by decide) ja

/-- Beispiel (nicht leer): Eine Stiftung, die auf 49 999 Euro sank und kostendeckend ist: `ja`. -/
example : aufloesungZ4 true 4999900 ja = ja := by
  decide

/-- Beispiel (nicht leer): Ein Fonds ist nach Z 4 nie betroffen, auch bei 1 000 Euro. -/
example : aufloesungZ4 false 100000 ja = nein := by
  decide

/-- Randtag (nach dem Modell nachgerechnet): Am 31. Dezember 2015 ist die Errichtung nicht nach diesem Gesetz zu prüfen (`offen`), am 1. Jänner 2016 schon. -/
example : errichtungsvermoegenAm ⟨2015, 12, 31⟩ nein true 5000000 ja ja = offen ∧
    errichtungsvermoegenAm ⟨2016, 1, 1⟩ nein true 5000000 ja ja = ja ∧
    errichtungsvermoegenAm ⟨2016, 3, 1⟩ ja true 5000000 ja ja = offen := by
  decide

/-- Randtag (nach dem Modell nachgerechnet): Ein Aufsichtsorgan nach Z 3 bei 301 Arbeitnehmern (über 300): `ja` bei einheitlicher Leitung. -/
example : aufsichtZ3 ja 301 = ja := by
  decide

/-- Randtag (nach dem Modell nachgerechnet): 59 Monate reichen für Abs 1 nicht, 60 Monate schon (Gründerwille und Erträge wie eingegeben). -/
example : umwandlungspflichtAbs1 true ja 59 nein = nein ∧ umwandlungspflichtAbs1 true ja 60 nein = ja := by
  decide

/-- Randtag (nach dem Modell nachgerechnet): Ein Tiefstwert von 4 999 999 Cent ist unterhalb der Grenze, 5 000 000 Cent nicht. -/
example : aufloesungZ4 true 4999999 ja = ja ∧ aufloesungZ4 true 5000000 ja = nein := by
  decide

/-- Beispiel (nicht leer): Für einen Fonds gilt dieselbe Grenze von 50 000 Euro (§ 8 Abs 1 Z 3; der Zusatz „bei Stiftungen“ entfällt nur).
    Ein Fonds mit 45 000 Euro kann nicht errichtet werden. -/
example : errichtungsvermoegen false 4500000 ja ja = nein := by
  decide

/-- Beispiele (nicht leer): die übrigen Ausgänge. -/
example : aufsichtZ2 ja 1000000001 1000000001 41 = ja ∧ aufsichtsorganPflicht nein nein nein = nein ∧
    aufsichtsorganPflicht offen nein nein = offen ∧ aufloesungZ4 true 100 offen = offen ∧
    stiftungBleibt ja nein offen = offen := by
  decide

end AustrianLawLean.BStFG

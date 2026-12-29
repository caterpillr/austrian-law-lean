import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Bundes-Stiftungs- und Fondsgesetz 2015: Vermögensgrenzen, Prüfer, Aufsichtsorgan, Umwandlung und Auflösung

Fassung: RIS, Bundes-Stiftungs- und Fondsgesetz 2015 (Gesetzesnummer `20009435`), Gesamttext in Kraft am 29. Dezember 2026
(Abruf 29. 12. 2026, Gesamttext).
Fassung: § 2 (`NOR40178239`), seit 1. Jänner 2016
Fassung: § 8 (`NOR40178245`), seit 1. Jänner 2016
Fassung: § 9 (`NOR40217556`), seit 1. Jänner 2021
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
* **Fristen** (§ 9 Abs 2, § 20 Abs 1, 2, 5 und 7, § 21 Abs 5, § 27 Abs 7): Gleicher Tag des Monats (`Datum.plusMonate`) bzw. 42 Tage für
  sechs Wochen. Die Verschiebung eines Endes an einem freien Tag steht nicht im Gesetz: dazwischen `offen` (`fristBis`).
  Berührt eine Frist den Zeitraum vom 22. März bis 30. April 2020, bleibt sie bis zum verlängerten Ende `offen`.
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
* § 10 (Bescheid der Behörde, Verfahren): nicht modelliert.
* § 20 Abs 3, 4 und 8 (Inhalt des Prüfberichts, Mängelbeseitigung ohne Frist, Register): keine Frist mit eigener Rechtsfolge.
* § 25 Abs 4 und § 27 Abs 6 (Eintragung im Register): kein Ergebnis.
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
-- Modultabelle: §§ 2, 8, 19, 20, 21, 25, 27 Bundes-Stiftungs- und Fondsgesetz 2015 (BStFG) | `knapp_unter_50000`, `ein_jahr_genuegt_nicht`, `z3_bis_300_nein`, `vier_jahre_keine_umwandlungspflicht`, `bstfg_rechnung_grenzen`, `bstfg_uebermittlung_grenzen`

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
    @key 20009435/p8/abs1/satz1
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

/-- Verwendungsklausel (§ 2 Abs 1 Satz 2): Schadet die Verwendung des Vermögens der Eigenschaft als Stiftung? `ja` heißt: sie schadet nicht,
    ohne Ausschluss in der Gründungserklärung und bei sichergestelltem Vermögen; sonst `offen`, denn der Text ordnet für den
    Ausschlussfall keine Folge an. Ob die Stiftung aus anderen Gründen endet (§§ 25, 27), sagt die Funktion nicht.
    `ausschluss` ist § 7 Abs 2 Z 7, `sichergestellt` die Wertung zu „zu keiner Zeit“.
    @key 20009435/p2/abs1/satz2
    @nicht-modelliert 20009435/p2/abs1/satz1: Begriff der Stiftung nach dem Zweck; Eingabe, nicht modelliert
    @nicht-modelliert 20009435/p2/abs2: Kirchen und Religionsgesellschaften; Eingabe, keine Schwelle
    @nicht-modelliert 20009435/p2/abs3: Gemeinnützigkeit nach § 35 BAO; Begriff nicht modelliert
    @nicht-modelliert 20009435/p2/abs4: Mildtätigkeit nach § 37 BAO; Begriff nicht modelliert -/
def verwendungUnschaedlich (ausschluss sichergestellt : Wertung) : Wertung :=
  match ausschluss, sichergestellt with
  | nein, ja => ja
  | _, _ => offen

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
    @nicht-modelliert 20009435/p20/abs3: Inhalt des Prüfberichts und Bestätigungsvermerk
    @nicht-modelliert 20009435/p20/abs4: Mängelbeseitigung und Überwachung durch das Aufsichtsorgan; Verfahren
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

/-! ## Fristen (§§ 9, 20, 21 und 27) -/

/-- Fristen dieses Gesetzes: Ist eine Handlung am Tag `tag` noch in der Frist, die am `ereignis` beginnt und rechnerisch am `ende`
    abläuft? Ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, sagt das Gesetz nicht: zwischen rechnerischem und
    verschobenem Ende `offen`. Berührt die Frist den Zeitraum vom 22. März bis 30. April 2020, bleibt sie bis zum spätesten
    verlängerten Ende `offen` (**Lesart**, `Grundlagen.GrundverkehrFrist.behoerdenfrist`). Ein Tag vor dem Ereignis ist `offen`. -/
def fristBis (ereignis ende tag : Datum) : Wertung :=
  if Datum.lt tag ereignis then offen else GrundverkehrFrist.behoerdenfrist ereignis ende tag

/-- Ab diesem Tag gilt § 20 Abs 1, 5 und 7 in der gerechneten Fassung (§ 32 Abs 3). -/
def fassung2017 : Datum := ⟨2017, 1, 1⟩

/-- § 20 Abs 1: Einnahmen- und Ausgabenrechnung samt Vermögensübersicht oder Jahresabschluss innerhalb von fünf Monaten nach dem Ende
    des Rechnungsjahres. `ja` heißt: am Tag `tag` erstellt, ist die Rechnung rechtzeitig. Rechnungsjahre, die vor dem 1. Jänner 2017
    enden, bleiben `offen` (Vorfassung nicht gelesen).
    @key 20009435/p20/abs1/satz3
    @nicht-modelliert 20009435/p20/abs1/satz1: Sorge für die Erkennbarkeit der Finanzlage; keine Schwelle, keine Frist
    @nicht-modelliert 20009435/p20/abs1/satz2: Einrichtung eines Rechnungswesens; keine Schwelle, keine Frist -/
def rechnungFrist (jahresende tag : Datum) : Wertung :=
  if Datum.lt jahresende fassung2017 then offen else fristBis jahresende (jahresende.plusMonate 5) tag

/-- § 20 Abs 7: Übermittlung an die Stiftungs- und Fondsbehörde bis spätestens neun Monate nach Abschluss des Rechnungsjahres. `ja`
    heißt: am Tag `tag` übermittelt, ist rechtzeitig. Rechnungsjahre vor 2017 wie oben `offen`.
    @key 20009435/p20/abs7 -/
def uebermittlungFrist (jahresende tag : Datum) : Wertung :=
  if Datum.lt jahresende fassung2017 then offen else fristBis jahresende (jahresende.plusMonate 9) tag

/-- § 20 Abs 2: Die Prüfung innerhalb von vier Monaten ab Erstellung der Rechnung (`erstellt`). Rechnungen vor 2016 `offen`.
    @key 20009435/p20/abs2/satz1
    @nicht-modelliert 20009435/p20/abs2/satz2: Vorlage der Unterlagen durch den Vorstand; keine Frist -/
def pruefungFrist (erstellt tag : Datum) : Wertung :=
  if Datum.lt erstellt geltungsbeginn then offen else fristBis erstellt (erstellt.plusMonate 4) tag

/-- § 20 Abs 5: Mängel sind binnen sechs Monaten ab Benachrichtigung zu beseitigen; wird dem nicht entsprochen, folgt die Mitteilung an
    die Behörde. `ja` heißt: am Tag `tag` beseitigt, ist rechtzeitig. Benachrichtigung vor 2017 `offen`.
    @key 20009435/p20/abs5/satz1
    @nicht-modelliert 20009435/p20/abs5/satz2: Mitteilung an die Behörde bei Nichtbefolgung; Folge des Fristablaufs, Verfahren
    @nicht-modelliert 20009435/p20/abs5/satz3: Abberufung und Neubestellung; Verfahren
    @nicht-modelliert 20009435/p20/abs5/satz4: keine aufschiebende Wirkung eines Rechtsmittels; keine Frist -/
def maengelFrist (benachrichtigt tag : Datum) : Wertung :=
  if Datum.lt benachrichtigt fassung2017 then offen else fristBis benachrichtigt (benachrichtigt.plusMonate 6) tag

/-- § 9 Abs 2: Das Finanzamt stellt innerhalb von sechs Wochen nach Erfüllung aller Verbesserungsaufträge (`erfuellt`) bescheidmäßig
    fest. Erfüllt vor dem 1. Jänner 2021 (Zuständigkeit des Finanzamts für Großbetriebe) `offen`.
    @key 20009435/p9/abs2/satz2
    @nicht-modelliert 20009435/p9/abs1: Anzeige der Errichtung; keine Frist
    @nicht-modelliert 20009435/p9/abs2/satz1: Prüfung nach § 41 BAO; Begriff nicht modelliert
    @nicht-modelliert 20009435/p9/abs2/satz3: Übermittlung an die Behörde; kein Ergebnis
    @nicht-modelliert 20009435/p9/abs3: Bescheid bei Nichtentsprechen; Verfahren
    @nicht-modelliert 20009435/p9/abs4: Verweis auf die BAO; kein Ergebnis -/
def finanzamtFrist (erfuellt tag : Datum) : Wertung :=
  if Datum.lt erfuellt ⟨2021, 1, 1⟩ then offen else fristBis erfuellt (erfuellt.plusTage 42) tag

/-- § 21 Abs 5: Kommen die Gründer der Pflicht zur Bestellung eines Aufsichtsorgans nicht innerhalb von sechs Monaten nach, bestellt
    der Kurator. `pflichtSeit` ist der Tag, ab dem die Pflicht besteht (**Lesart**: der Text nennt den Beginn nicht). `ja` heißt: am
    Tag `tag` bestellt, ist rechtzeitig.
    @key 20009435/p21/abs5 -/
def aufsichtsorganFrist (pflichtSeit tag : Datum) : Wertung :=
  if Datum.lt pflichtSeit geltungsbeginn then offen else fristBis pflichtSeit (pflichtSeit.plusMonate 6) tag

/-- § 27 Abs 7: Gläubiger melden ihre Ansprüche spätestens innerhalb eines Monats nach Veröffentlichung der Aufforderung
    (`veroeffentlicht`) an. `ja` heißt: die Anmeldung am Tag `tag` ist rechtzeitig.
    @key 20009435/p27/abs7/satz1
    @nicht-modelliert 20009435/p27/abs7/satz3: Verweis auf § 213 Aktiengesetz; nicht modelliert
    @nicht-modelliert 20009435/p27/abs7/satz4: Vermögen an den Letztbegünstigten; Eingabe
    @nicht-modelliert 20009435/p27/abs7/satz5: Teilung bei mehreren Letztbegünstigten; Gestaltung der Gründungserklärung -/
def glaeubigerFrist (veroeffentlicht tag : Datum) : Wertung :=
  if Datum.lt veroeffentlicht geltungsbeginn then offen else fristBis veroeffentlicht (veroeffentlicht.plusMonate 1) tag

/-- § 20 Abs 1: Rechnungsjahr bis 31. Dezember 2025 (Ende der fünf Monate ist Sonntag, 31. Mai 2026): am Sonntag rechtzeitig, am
    Montag `offen`, am Dienstag zu spät.
    @key 20009435/p20/abs1/satz3 -/
theorem bstfg_rechnung_grenzen :
    rechnungFrist ⟨2025, 12, 31⟩ ⟨2026, 5, 31⟩ = ja ∧ rechnungFrist ⟨2025, 12, 31⟩ ⟨2026, 6, 1⟩ = offen ∧
    rechnungFrist ⟨2025, 12, 31⟩ ⟨2026, 6, 2⟩ = nein ∧ rechnungFrist ⟨2025, 12, 31⟩ ⟨2025, 12, 30⟩ = offen ∧
    rechnungFrist ⟨2016, 12, 31⟩ ⟨2017, 1, 2⟩ = offen ∧ rechnungFrist ⟨2017, 1, 1⟩ ⟨2017, 6, 1⟩ = ja := by
  decide +kernel

/-- § 20 Abs 7: Rechnungsjahr bis 31. Dezember 2022, neun Monate enden am Samstag, 30. September 2023.
    @key 20009435/p20/abs7 -/
theorem bstfg_uebermittlung_grenzen :
    uebermittlungFrist ⟨2022, 12, 31⟩ ⟨2023, 9, 30⟩ = ja ∧ uebermittlungFrist ⟨2022, 12, 31⟩ ⟨2023, 10, 2⟩ = offen ∧
    uebermittlungFrist ⟨2022, 12, 31⟩ ⟨2023, 10, 3⟩ = nein ∧ uebermittlungFrist ⟨2016, 12, 31⟩ ⟨2017, 1, 2⟩ = offen ∧
    uebermittlungFrist ⟨2017, 1, 1⟩ ⟨2017, 10, 1⟩ = ja := by
  decide +kernel

/-- Fünf Monate nach dem 31. Dezember 2019 fallen ins Frühjahr 2020: nach dem 31. Mai 2020 bleibt es zunächst `offen`, später
    ist die Frist verstrichen. -/
theorem rechnung_fruehjahr2020 :
    rechnungFrist ⟨2019, 12, 31⟩ ⟨2020, 6, 30⟩ = offen ∧ rechnungFrist ⟨2019, 12, 31⟩ ⟨2020, 12, 31⟩ = nein := by
  decide +kernel

/-- § 20 Abs 2 und 5: vier Monate ab Erstellung, sechs Monate ab Benachrichtigung.
    @key 20009435/p20/abs2/satz1
    @key 20009435/p20/abs5/satz1 -/
theorem pruefung_und_maengel_grenzen :
    pruefungFrist ⟨2026, 5, 4⟩ ⟨2026, 9, 4⟩ = ja ∧ pruefungFrist ⟨2026, 5, 4⟩ ⟨2026, 9, 7⟩ = nein ∧
    pruefungFrist ⟨2015, 12, 31⟩ ⟨2016, 1, 4⟩ = offen ∧ pruefungFrist ⟨2016, 1, 1⟩ ⟨2016, 5, 2⟩ = offen ∧
    maengelFrist ⟨2026, 5, 4⟩ ⟨2026, 11, 4⟩ = ja ∧ maengelFrist ⟨2026, 5, 4⟩ ⟨2026, 11, 5⟩ = nein ∧
    maengelFrist ⟨2016, 12, 31⟩ ⟨2017, 1, 2⟩ = offen ∧ maengelFrist ⟨2017, 1, 1⟩ ⟨2017, 7, 1⟩ = ja := by
  decide +kernel

/-- § 9 Abs 2, § 21 Abs 5 und § 27 Abs 7 mit Ende an einem Samstag: rechnerisches Ende `ja`, Montag `offen`, Dienstag `nein`.
    @key 20009435/p9/abs2/satz2
    @key 20009435/p21/abs5
    @key 20009435/p27/abs7/satz1 -/
theorem weitere_fristen_grenzen :
    finanzamtFrist ⟨2026, 5, 2⟩ ⟨2026, 6, 13⟩ = ja ∧ finanzamtFrist ⟨2026, 5, 2⟩ ⟨2026, 6, 15⟩ = offen ∧
    finanzamtFrist ⟨2026, 5, 2⟩ ⟨2026, 6, 16⟩ = nein ∧ finanzamtFrist ⟨2020, 12, 31⟩ ⟨2021, 1, 4⟩ = offen ∧
    aufsichtsorganFrist ⟨2025, 11, 30⟩ ⟨2026, 5, 30⟩ = ja ∧ aufsichtsorganFrist ⟨2025, 11, 30⟩ ⟨2026, 6, 1⟩ = offen ∧
    aufsichtsorganFrist ⟨2025, 11, 30⟩ ⟨2026, 6, 2⟩ = nein ∧ aufsichtsorganFrist ⟨2015, 12, 31⟩ ⟨2016, 1, 4⟩ = offen ∧
    glaeubigerFrist ⟨2026, 5, 6⟩ ⟨2026, 6, 6⟩ = ja ∧ glaeubigerFrist ⟨2026, 5, 6⟩ ⟨2026, 6, 8⟩ = offen ∧
    glaeubigerFrist ⟨2026, 5, 6⟩ ⟨2026, 6, 9⟩ = nein ∧ glaeubigerFrist ⟨2015, 12, 31⟩ ⟨2016, 1, 4⟩ = offen := by
  decide +kernel

/-- Ränder der Stichtage der Fristfunktionen: am ersten Tag gerechnet, die Sechs-Wochen-Frist endet genau nach 42 Tagen (Montag,
    15. Juni 2026). -/
example : pruefungFrist ⟨2016, 1, 1⟩ ⟨2016, 4, 29⟩ = ja ∧ finanzamtFrist ⟨2021, 1, 1⟩ ⟨2021, 2, 12⟩ = ja ∧
    finanzamtFrist ⟨2026, 5, 4⟩ ⟨2026, 6, 15⟩ = ja ∧ finanzamtFrist ⟨2026, 5, 4⟩ ⟨2026, 6, 16⟩ = nein ∧
    aufsichtsorganFrist ⟨2016, 1, 1⟩ ⟨2016, 7, 1⟩ = ja ∧ glaeubigerFrist ⟨2016, 1, 1⟩ ⟨2016, 2, 1⟩ = ja := by
  decide +kernel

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
    @key 20009435/p27/abs1/satz1
    @key 20009435/p27/abs1/z4
    @nicht-modelliert 20009435/p27/abs1/z1: Ablauf der Dauer eines Fonds; Tatsache, nicht gerechnet
    @nicht-modelliert 20009435/p27/abs1/z2: Zweck nicht mehr erreichbar; Wertung, nicht modelliert
    @nicht-modelliert 20009435/p27/abs1/z3: Widerruf der Gründung durch den Gründer; Eingabe
    @nicht-modelliert 20009435/p27/abs2: Mitteilung der Voraussetzung an die Behörde; Verfahren
    @nicht-modelliert 20009435/p27/abs3: Auflösung von Amts wegen (Strafgesetz, Zweck, § 28); Verfahren
    @nicht-modelliert 20009435/p27/abs4: Parteistellung der Finanzprokuratur; Verfahren
    @nicht-modelliert 20009435/p27/abs5: Abwicklung nach der Gründungserklärung; Eingabe
    @nicht-modelliert 20009435/p27/abs6: Eintragung im Register; kein Ergebnis
    @nicht-modelliert 20009435/p27/abs7/satz2: Veröffentlichung im Amtsblatt; Verfahren -/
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
    verwendungUnschaedlich nein offen = offen ∧ verwendungUnschaedlich nein ja = ja ∧ verwendungUnschaedlich ja ja = offen := by
  decide

/-- Ränder und Verknüpfungen (aus der Mutationsprüfung): gleiche Grenze 10 Millionen Euro, beide Voraussetzungen der Errichtung und
    der Umwandlung, gemischte Betragsarten, Tag des Ereignisses. -/
example : aufsichtZ1 1000000000 1000000000 = offen ∧ aufsichtZ1 200000000 200000000 = offen ∧
    aufsichtZ2 ja 200000000 200000000 41 = offen ∧ errichtungsvermoegen true 6000000 ja nein = nein ∧
    errichtungsvermoegenAm ⟨2016, 3, 1⟩ nein false 6000000 ja nein = ja ∧
    errichtungsvermoegenAm ⟨2016, 3, 1⟩ nein true 6000000 ja nein = nein ∧ pruefpflicht nein 200000000 200000000 = offen ∧
    umwandlungspflichtAbs1 true nein 60 nein = nein ∧ rechnungFrist ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = ja := by
  decide +kernel

/-! **Mutation:** Vertauschen der beiden Jahre (§§ 19 Abs 2, 20 Abs 6, 21 Abs 2 Z 1 und 2) bleibt unentdeckt und ist gleichwertig:
    Beide Jahre gehen gleich in die Bedingung ein. -/

end AustrianLawLean.BStFG

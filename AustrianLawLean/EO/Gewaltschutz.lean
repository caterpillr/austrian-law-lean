import AustrianLawLean.SPG.Betretungsverbot
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Einstweilige Verfügungen zum Schutz vor Gewalt (§§ 382b bis 382e, 382f Abs 4 EO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Wortlaut §§ 382b, 382c erneut geprüft am 11. Dezember
2026), CC BY 4.0. EO § 382b (`NOR40233896`), § 382c (`NOR40233899`), § 382d (`NOR40233901`), § 382e
(`NOR40233916`), § 382f (`NOR40238965`), § 78 (`NOR40233593`, geprüft am 22. Dezember 2026). Gesetzesnummer der Exekutionsordnung: 10001700.

Zitate:
* **§ 382b EO:** „Das Gericht hat einer Person, die einer anderen Person durch einen körperlichen
  Angriff, eine Drohung mit einem solchen oder ein die psychische Gesundheit erheblich
  beeinträchtigendes Verhalten das weitere Zusammenleben unzumutbar macht, auf deren Antrag 1. das
  Verlassen der Wohnung und deren unmittelbarer Umgebung aufzutragen und 2. die Rückkehr in die
  Wohnung und deren unmittelbare Umgebung zu verbieten, wenn die Wohnung der Befriedigung des
  dringenden Wohnbedürfnisses des Antragstellers dient.“
* **§ 382c EO:** „Das Gericht hat einer Person, die einer anderen Person durch einen körperlichen
  Angriff, eine Drohung mit einem solchen oder ein die psychische Gesundheit erheblich
  beeinträchtigendes Verhalten das weitere Zusammentreffen unzumutbar macht, auf deren Antrag 1. den
  Aufenthalt an bestimmt zu bezeichnenden Orten zu verbieten, 2. aufzutragen, das Zusammentreffen
  sowie die Kontaktaufnahme mit dem Antragsteller zu vermeiden und 3. zu verbieten, sich dem
  Antragsteller oder bestimmt zu bezeichnenden Orten in einem bestimmten Umkreis anzunähern, soweit
  dem nicht schwerwiegende Interessen des Antragsgegners zuwiderlaufen.“
* **§ 382d EO** (Auszug): „Der Anspruch auf Unterlassung von Eingriffen in die Privatsphäre kann
  insbesondere durch folgende Mittel gesichert werden: 1. Verbot persönlicher Kontaktaufnahme sowie
  Verbot der Verfolgung der gefährdeten Partei, 2. Verbot brieflicher, telefonischer oder sonstiger
  Kontaktaufnahme, 3. Verbot des Aufenthalts an bestimmt zu bezeichnenden Orten, 4. Verbot der
  Weitergabe und Verbreitung von personenbezogenen Daten und Lichtbildern der gefährdeten Partei, […]
  8. Verbot, sich der gefährdeten Partei oder bestimmt zu bezeichnenden Orten in einem bestimmten
  Umkreis anzunähern.“ (Z 5 bis 7: Bestellungen unter fremden Daten, Veranlassung Dritter,
  Verbreiten höchstpersönlicher Tatsachen und Bildaufnahmen.)
* **§ 382e Abs 1 und 2 EO:** „Eine einstweilige Verfügung zum Schutz vor Gewalt in Wohnungen kann
  längstens für sechs Monate angeordnet werden. (2) Eine einstweilige Verfügung zum allgemeinen Schutz
  vor Gewalt oder zum Schutz vor Eingriffen in die Privatsphäre kann längstens für ein Jahr angeordnet
  werden. Gleiches gilt für eine Verlängerung der einstweiligen Verfügung nach Zuwiderhandeln durch den
  Antragsgegner.“
* **§ 382e Abs 4 EO:** „Verfahren in der Hauptsache im Sinn des § 391 Abs. 2 sind bei einstweiligen
  Verfügungen nach § 382b und bei einer mit dieser gemeinsam erlassenen einstweiligen Verfügung nach
  § 382c Verfahren auf Scheidung, Aufhebung oder Nichtigerklärung der Ehe, Verfahren über die
  Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse und Verfahren zur Klärung
  der Benützungsberechtigung an der Wohnung.“
* **§ 382f Abs 4 EO:** „Das Gericht kann in Verfahren nach den §§ 382b und 382c einem Antragsgegner,
  der noch nicht an einer Gewaltpräventionsberatung nach § 38a Abs. 8 SPG teilgenommen hat, auf
  Antrag der gefährdeten Partei oder von Amts wegen auftragen, binnen fünf Tagen ab Erlassung einer
  einstweiligen Verfügung eine Beratungsstelle für Gewaltprävention (Abs. 6) zur Vereinbarung einer
  Beratung zu kontaktieren und aktiv an einer Beratung zur Gewaltprävention teilzunehmen. Die Beratung
  hat längstens innerhalb von 14 Tagen ab Kontaktaufnahme erstmals stattzufinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "EO §382b"` und `"EO §382c"` (Justiz; je 10 Treffer gesichtet).
* **OGH RS0110446** (`ECLI:AT:OGH0002:1998:RS0110446`, Satz 1): »Maßgeblich für die Beurteilung der
  Unzumutbarkeit eines weiteren Zusammenlebens nach § 382b EO sind Ausmaß, Häufigkeit und Intensität
  der bereits - auch schon länger zurückliegenden - angedrohten oder gar verwirklichten Angriffe sowie
  bei - ernst gemeinten und als solche verstandenen - Drohungen die Wahrscheinlichkeit deren
  Ausführung.« Die Unzumutbarkeit bleibt deshalb ein Wertungsparameter des Modells.
* **OGH RS0110444** (`ECLI:AT:OGH0002:1998:RS0110444`, Satz 2–4): »[…] Die Gründe für die Unzumutbarkeit
  eines weiteren Zusammenlebens nach § 382b EO sind verschuldensunabhängig. Die gerichtliche
  Provisorialentscheidung hat auf die künftig zu gewärtigende Situation abzustellen. Objektiver
  Beurteilungsmaßstab sind die Umstände des Einzelfalls.«
* **OGH RS0121302** (`ECLI:AT:OGH0002:2006:RS0121302`, Satz 1): »Die mit einem Scheidungsverfahren
  üblicherweise verbundene nervliche Belastung ist noch keine erhebliche Beeinträchtigung der
  psychischen Gesundheit.«
* **OGH RS0124434** (`ECLI:AT:OGH0002:2008:RS0124434`): Die Erlassung setzt »die Bescheinigung eines konkreten Verhaltens des Antragsgegners« voraus, das Gewaltanwendung im weiteren Sinn beinhaltet; »die Bescheinigung des bloßen Verdachts« genügt nicht.
* **OGH RS0112179** (`ECLI:AT:OGH0002:1999:RS0112179`, zu § 382b Abs 2 EO aF; Einordnung des Modells: heute § 382c EO, vom OGH fortgeführt z. B. 7Ob38/21w; Auszug): »Bei Verfügungen nach § 382b Abs 2 EO
  ist eine Interessenabwägung zwingend vorzunehmen […] Der Sicherungsantrag nach § 382b Abs 2 EO ist
  abzuweisen, wenn die Interessenabwägung zu Gunsten des Antragsgegners ausgeht, das heißt, wenn
  schwerwiegende Interessen des Antragsgegners entgegenstehen.«
* **OGH RS0118055** (`ECLI:AT:OGH0002:2003:RS0118055`, im Text zu § 49 EheG; laut RIS-Normzuordnung auch § 382b EO; Satz 2): Zu körperlicher Gewalt: »[…] Bei ihr kommt es (anders als beim ebenfalls genannten
  "schweren" seelischen Leid) auf die Schwere der Beeinträchtigung grundsätzlich nicht an.«

## Befunde

* **Drei Arten, zwei Höchstdauern (`wohnung_halb_so_lang_wie_allgemein`):** Die
  einstweilige Verfügung zum Schutz vor Gewalt in Wohnungen (§ 382b) darf längstens sechs Monate
  dauern, die zum allgemeinen Schutz (§ 382c) und zum Schutz der Privatsphäre (§ 382d) längstens ein
  Jahr. Für eine Verlängerung nach Zuwiderhandeln nennt das Gesetz nur die Jahresgrenze für §§ 382c
  und 382d (`verlaengerung_nur_382c_382d`).
* **Wohnbedürfnis nur bei § 382b (`allgemeiner_schutz_ohne_wohnbeduerfnis`):** Der Auftrag, die Wohnung
  zu verlassen, setzt voraus, dass sie dem dringenden Wohnbedürfnis des Antragstellers dient; der
  allgemeine Schutz (§ 382c) nicht.
* **Nie ohne Antrag und Verhalten (`kann_382b_braucht_antrag`, `kann_382b_braucht_verhalten`).**
* **Fünf Tage für den Kontakt, gleich gerechnet wie beim Betretungsverbot (`beratungsfristen_wie_spg`):**
  Der gerichtliche Auftrag zur Gewaltpräventionsberatung nach § 382f Abs 4 EO nennt dieselbe Frist zur
  Kontaktaufnahme wie § 38a Abs 8 SPG (fünf Tage); das Modell rechnet beide gleich (`t + 5`, ohne
  Verschiebung auf einen Werktag); `kontaktfristEnde` ist also nur das **rechnerische** Fristende.
  Für das gerichtliche Verfahren gilt nicht § 38a Abs 12 SPG, sondern nach § 78 Abs 1 EO („Soweit in
  diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren die Jurisdiktionsnorm, die
  Zivilprozessordnung und ihre Einführungsgesetze sinngemäß anzuwenden“) die ZPO: Bei einer nach Tagen
  bestimmten Frist wird der Tag der Erlassung nicht mitgerechnet (§ 125 Abs 1 ZPO; das Modell rechnet
  so), und „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der
  nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen“ (§ 126
  Abs 2 ZPO). Abs 1 derselben Bestimmung nennt die Fristen, für die das gilt: „Der Beginn und Lauf von
  gesetzlichen und richterlichen Fristen werden durch Samstage, Sonntage, Feiertage oder den Karfreitag
  nicht behindert“ (`NOR40138482`, Abfrage am 6. Dezember 2026); eine vom Gericht gesetzte Frist ist dem
  Wortlaut nach eine richterliche. Die aufgetragene Handlung geht aber an die Beratungsstelle und ist keine
  Prozesshandlung. Das Modell rechnet die Frist deshalb als materielle (**Lesart**, keine Entscheidung zu § 382f
  Abs 4 EO; die RIS-Rechtssätze zu § 126 ZPO, Abfrage `ZPO §126`, behandeln andere Fristen): Nach § 903 Satz 3 ABGB
  und Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983, rückt ein Ende am
  Samstag, Sonntag oder Feiertag auf den nächsten Werktag, wie nach § 126 Abs 2 ZPO. Nur am Karfreitag macht die
  Einordnung einen Unterschied: Nach § 126 Abs 2 ZPO rückte das Ende fest, als materielle Frist bleibt es offen
  (Belege in `EO.Fristart78`). Die Gleichsetzung mit dem Betretungsverbot
  (ohne Verschiebung) ist demnach nur für das rechnerische Ende richtig. Die 14-Tage-Frist bis zur
  ersten Beratung (§ 382f Abs 4 Satz 2) rechnet `Gewaltschutzverfahren382f.erstberatung382f`.

  **Issue #16, teilweise (Stand 9. 12. 2026):** Die Materialien zu Abs 4 (Erläuterungen, 1102 der
  Beilagen XXVII. GP, www.parlament.gv.at/dokument/XXVII/I/1102/fnameorig_1002362.html, Zu Z 1 und 2
  §§ 382f und 503 EO) nennen die Frist so: ‚Der Auftrag des Gerichts geht dahin, dass der Antragsgegner
  binnen fünf Tagen ab Erlassung der einstweiligen Verfügung eine Beratungsstelle zur Gewaltprävention
  zwecks Vereinbarung einer Beratung kontaktieren und dann aktiv an einer Beratung teilnehmen muss. Die
  Beratung selbst hat – so wie die Beratung nach § 38a des Sicherheitspolzeigesetzes [sic] – binnen 14 Tagen
  zu beginnen. Mit diesen vergleichsweise knappen Fristen soll sichergestellt werden, dass die Beratung
  als präventive Maßnahme zeitnah zum Anlass […] in die Wege geleitet und durchgeführt wird.‘ Die
  Materialien sagen nichts zu Wochenenden und Feiertagen; sie zeigen nur, dass die Frist dem Muster des
  § 38a Abs 8 SPG folgt (Zweck: Zeitnähe) und eine vom Gericht aufgetragene Frist ist. Das spricht
  weder für noch gegen die Anwendung des § 126 Abs 2 ZPO. Die Auszählung ist
  `kontaktfristVerschoben` (materielle Frist; der 24. Dezember ist kein freier Tag), dieselbe Annahme wie in `Gewaltschutzverfahren382f.kontaktfrist382f`;
  `kontaktfristEnde` bleibt das rechnerische Ende. Abgefragt (Issue #16, Stand 9. 12. 2026): RIS-OGD Justiz, Suchwort
  „Gewaltpräventionsberatung“ (0 Treffer), `ris.py judikatur "ZPO §126" --gericht Justiz` (keine
  Entscheidung zu gerichtlich aufgetragenen Handlungsfristen nach § 382f EO), VwGH, Suchwort
  „Gewaltpräventionsberatung“ (3 Rechtssätze, keine zur Kontaktfrist); Landesverwaltungsgerichte nur zur
  Parallelnorm § 38a Abs 8 SPG (Analogie, nicht bindend, nicht gelesen). Warum das Modell § 903 ABGB
  und nicht § 126 ZPO heranzieht, steht oben und in `EO.Fristart78` (Stand 22. 12. 2026).

## Wertungen (AP 177)

Die fünf Wertungsfelder in `Verhalten` und `Lage` (alle früher `Bool := false`) sind jetzt
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit Voreinstellung `offen`:
* `Verhalten.psychischBeeintraechtigend` (§§ 382b, 382c: „ein die psychische Gesundheit erheblich
  beeinträchtigendes Verhalten“, vgl. RS0121302),
* `Lage.zusammenlebenUnzumutbar` (§ 382b: „das weitere Zusammenleben unzumutbar macht“, vgl. RS0110446,
  RS0110444),
* `Lage.zusammentreffenUnzumutbar` (§ 382c: „das weitere Zusammentreffen unzumutbar macht“),
* `Lage.dringendesWohnbeduerfnis` (§ 382b: „wenn die Wohnung der Befriedigung des dringenden
  Wohnbedürfnisses des Antragstellers dient“),
* `Lage.schwerwiegendeInteressenGegenMittel` (§ 382c: „soweit dem nicht schwerwiegende Interessen des
  Antragsgegners zuwiderlaufen“, vgl. RS0112179; früher nahm `false` still an, dass keine schwerwiegenden
  Interessen entgegenstehen).

`Verhalten.genuegt`, `kann382b` und `kann382c` haben den Ergebnistyp `Grundlagen.Wertung.Wertung` und
verknüpfen Tatsachen (`ofBool`) und Wertungen nach Kleene (`Wertung.oder`, `Wertung.und`, `Wertung.nicht`).
Ein körperlicher Angriff oder eine Drohung ergibt `Verhalten.genuegt = ja` auch bei offenem
`psychischBeeintraechtigend`. Umgekehrt führen ein fehlender Antrag (`antrag = false`), ein verneintes
Verhalten (`Verhalten.genuegt = nein`), eine verneinte Unzumutbarkeit, fehlendes Wohnbedürfnis (§ 382b)
oder bejahte schwerwiegende Gegeninteressen (§ 382c) auch bei offenen übrigen Wertungen zwingend zu `nein`.
Hängt das Ergebnis an einer offenen Wertung, liefern die Funktionen `offen`, nie `ja` oder `nein`
(`Verhalten.genuegt_mono`, `Verhalten.genuegt_bestimmt_bleibt`, `kann382b_mono`,
`kann382b_bestimmt_bleibt`, `kann382c_mono`, `kann382c_bestimmt_bleibt`,
`kann382c_offene_interessen_nie_ja`).

**Verbleibende `Bool`-Felder und ihre Voreinstellungsrichtung:**
* `Verhalten.koerperlicherAngriff : Bool := false` (Tatsachenparameter zu §§ 382b, 382c; vgl. RS0118055;
  Voreinstellung `false` = streng gegen den Antragsteller, kein körperlicher Angriff angenommen).
* `Verhalten.drohung : Bool := false` (Tatsachenparameter zu §§ 382b, 382c: „eine Drohung mit einem
  solchen“; Voreinstellung `false` = streng gegen den Antragsteller, keine Drohung angenommen).
* `Lage.antrag : Bool := true` (Verfahrensparameter zu §§ 382b, 382c: „auf deren Antrag“; Voreinstellung
  `true` = permissiv für den Antragsteller, ein Antrag wird angenommen).
* Pflichtparameter ohne Voreinstellung: `beratungAuftragbar` (`schonTeilgenommen`).

**Annahme (Übergangsrecht):** Der Antrag auf die einstweilige Verfügung ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 7 EO, `Uebergang502`). Für ältere Anträge gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.

## Nicht modelliert

* Die Unzumutbarkeit des Zusammenlebens oder Zusammentreffens, die Erheblichkeit der Beeinträchtigung
  der psychischen Gesundheit und die Frage, wann Interessen des Antragsgegners „schwerwiegend“ sind
  (Wertungsfelder, vom Aufrufer zu entscheiden); Bescheinigung (§ 389 EO), Gefahrenbescheinigung und Sicherungszweck.
* Der Eingriff in die Privatsphäre nach § 382d als Voraussetzung (Anspruch auf Unterlassung): nur die
  Mittel sind aufgezählt.
* Die zusätzliche Befristung mit dem Abschluss des Hauptverfahrens (§ 382e Abs 3: das Verhältnis zur
  Höchstdauer ist nicht abschließend geklärt; die Rechtsprechung RS0116471 zu früherem Wortlaut wird
  nicht übernommen) und die Klagefrist (§ 391 EO).
* Das Verfahren (§ 382f Abs 1 bis 3, 5, 6: Vertretung durch Opferschutzeinrichtung, Absehen von der
  Anhörung, Zustellung), die Abgabestelle (§ 382g), die Verständigungen (§ 382h), das Zusammenspiel mit
  § 382a (Mietrecht) und die Wirkung der Zuwiderhandlung (§ 382i und folgende).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 382b bis 382e, 382f Abs 4 EO, OGH RS0110446, RS0110444, RS0121302, RS0124434, RS0112179, RS0118055 | `allgemeiner_schutz_ohne_wohnbeduerfnis`, `wohnung_halb_so_lang_wie_allgemein`, `verlaengerung_nur_382c_382d`, `beratungsfristen_wie_spg`, `EO.Gewaltschutz.Verhalten.genuegt_bestimmt_bleibt`, `kann382b_bestimmt_bleibt`, `kann382c_bestimmt_bleibt`, `kann382c_offene_interessen_nie_ja` (verbleibende `Bool`-Voreinstellungen: Tatsachenparameter `EO.Gewaltschutz.Verhalten.koerperlicherAngriff` und `EO.Gewaltschutz.Verhalten.drohung` `false` = streng gegen den Antragsteller; Verfahrensparameter `EO.Gewaltschutz.Lage.antrag` `true` = permissiv für den Antragsteller)

namespace AustrianLawLean.EO.Gewaltschutz

/-- Das Verhalten des Antragsgegners nach §§ 382b, 382c EO (jede Alternative genügt). Die Wertung
    `psychischBeeintraechtigend` ist `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`. -/
structure Verhalten where
  /-- Ein körperlicher Angriff (Tatsachenparameter, Voreinstellung `false` = streng gegen den
      Antragsteller). -/
  koerperlicherAngriff : Bool := false
  /-- Eine Drohung mit einem körperlichen Angriff (Tatsachenparameter, Voreinstellung `false` = streng
      gegen den Antragsteller). -/
  drohung : Bool := false
  /-- Ein die psychische Gesundheit erheblich beeinträchtigendes Verhalten (Wertung, Voreinstellung
      `offen`, siehe OGH RS0121302). -/
  psychischBeeintraechtigend : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Verhalten`: `v'` verfeinert `v`, wenn `psychischBeeintraechtigend`
    verfeinert wird und beide Tatsachenfelder gleich bleiben. -/
def Verhalten.Verfeinert (v v' : Verhalten) : Prop :=
  v.koerperlicherAngriff = v'.koerperlicherAngriff ∧
  v.drohung = v'.drohung ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.psychischBeeintraechtigend v'.psychischBeeintraechtigend

/-- Eines der drei Verhaltensmerkmale liegt vor (Kleene-„oder“). Bei körperlichem Angriff oder Drohung
    steht `ja` auch bei offenem `psychischBeeintraechtigend` fest. -/
def Verhalten.genuegt (v : Verhalten) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (Grundlagen.Wertung.Wertung.ofBool (v.koerperlicherAngriff || v.drohung))
    v.psychischBeeintraechtigend

/-- Die Lage für einen Antrag nach §§ 382b, 382c EO. Alle vier Wertungsfelder sind
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`; `antrag` ist ein Verfahrensparameter
    (Voreinstellung `true`). -/
structure Lage where
  /-- Das Verhalten. -/
  verhalten : Verhalten
  /-- Das weitere Zusammenleben ist unzumutbar (§ 382b; Wertung, Voreinstellung `offen`, siehe OGH
      RS0110446, RS0110444). -/
  zusammenlebenUnzumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- Das weitere Zusammentreffen ist unzumutbar (§ 382c; Wertung, Voreinstellung `offen`). -/
  zusammentreffenUnzumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- Die Wohnung dient der Befriedigung des dringenden Wohnbedürfnisses des Antragstellers (§ 382b;
      Wertung, Voreinstellung `offen`). -/
  dringendesWohnbeduerfnis : Grundlagen.Wertung.Wertung := .offen
  /-- Ein Antrag liegt vor (Verfahrensparameter, Voreinstellung `true` = permissiv für den
      Antragsteller). -/
  antrag : Bool := true
  /-- Dem begehrten Mittel laufen schwerwiegende Interessen des Antragsgegners zuwider (§ 382c;
      Wertung, Voreinstellung `offen`, siehe OGH RS0112179). -/
  schwerwiegendeInteressenGegenMittel : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Lage`: `l'` verfeinert `l`, wenn das Verhalten und die vier Wertungsfelder
    verfeinert werden und `antrag` gleich bleibt. -/
def Lage.Verfeinert (l l' : Lage) : Prop :=
  l.verhalten.Verfeinert l'.verhalten ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.zusammenlebenUnzumutbar l'.zusammenlebenUnzumutbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.zusammentreffenUnzumutbar l'.zusammentreffenUnzumutbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.dringendesWohnbeduerfnis l'.dringendesWohnbeduerfnis ∧
  l.antrag = l'.antrag ∧
  Grundlagen.Wertung.Wertung.Verfeinert l.schwerwiegendeInteressenGegenMittel
    l'.schwerwiegendeInteressenGegenMittel

/-- § 382b EO: Auftrag zum Verlassen der Wohnung und Rückkehrverbot (Kleene-„und“). Hängt an der
    Verfahrens-Voreinstellung `antrag := true`. -/
def kann382b (l : Lage) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool l.antrag)
    (Grundlagen.Wertung.Wertung.und l.verhalten.genuegt
      (Grundlagen.Wertung.Wertung.und l.zusammenlebenUnzumutbar l.dringendesWohnbeduerfnis))

/-- § 382c EO: Aufenthaltsverbot, Kontaktvermeidung und Annäherungsverbot, soweit nicht schwerwiegende
    Interessen des Antragsgegners zuwiderlaufen (Kleene-„und“ mit `Wertung.nicht`). Hängt an der
    Verfahrens-Voreinstellung `antrag := true`. -/
def kann382c (l : Lage) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool l.antrag)
    (Grundlagen.Wertung.Wertung.und l.verhalten.genuegt
      (Grundlagen.Wertung.Wertung.und l.zusammentreffenUnzumutbar
        (Grundlagen.Wertung.Wertung.nicht l.schwerwiegendeInteressenGegenMittel)))

/-- Die Art der einstweiligen Verfügung. -/
inductive Art where
  /-- § 382b: Schutz vor Gewalt in Wohnungen. -/
  | wohnung
  /-- § 382c: allgemeiner Schutz vor Gewalt. -/
  | allgemein
  /-- § 382d: Schutz vor Eingriffen in die Privatsphäre. -/
  | privatsphaere
  deriving DecidableEq, Repr

/-- § 382e Abs 1 und 2 EO: Höchstdauer in Monaten (sechs Monate, sonst ein Jahr). -/
def hoechstdauerMonate : Art → Nat
  | .wohnung => 6
  | .allgemein => 12
  | .privatsphaere => 12

/-- § 382e Abs 2 Satz 2 EO: Höchstdauer in Monaten einer Verlängerung nach Zuwiderhandeln durch den
    Antragsgegner. `none`: das Gesetz regelt für § 382b keine Verlängerung nach Zuwiderhandeln. -/
def verlaengerungNachZuwiderhandeln : Art → Option Nat
  | .wohnung => none
  | .allgemein => some 12
  | .privatsphaere => some 12

/-- § 382e Abs 1 und 2 EO: Ist die angeordnete Dauer zulässig? -/
def dauerZulaessig (a : Art) (monate : Nat) : Bool := decide (monate ≤ hoechstdauerMonate a)

/-- Verfahren in der Hauptsache (§ 382e Abs 4 EO, § 391 Abs 2 EO). -/
inductive Hauptsache where
  /-- Scheidung, Aufhebung oder Nichtigerklärung der Ehe. -/
  | scheidung
  /-- Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse. -/
  | aufteilung
  /-- Klärung der Benützungsberechtigung an der Wohnung. -/
  | benuetzungsberechtigung
  /-- Ein anderes Verfahren. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 382e Abs 4 EO: Ist das Verfahren ein Hauptverfahren zur einstweiligen Verfügung nach § 382b? -/
def istHauptsache382b : Hauptsache → Bool
  | .scheidung => true
  | .aufteilung => true
  | .benuetzungsberechtigung => true
  | .sonstiges => false

/-- Die acht Mittel nach § 382d EO. -/
inductive Mittel382d where
  /-- Z 1: persönliche Kontaktaufnahme und Verfolgung. -/ | persoenlicheKontaktaufnahme
  /-- Z 2: briefliche, telefonische oder sonstige Kontaktaufnahme. -/ | sonstigeKontaktaufnahme
  /-- Z 3: Aufenthalt an bestimmten Orten. -/ | aufenthalt
  /-- Z 4: Weitergabe personenbezogener Daten und Lichtbilder. -/ | datenWeitergabe
  /-- Z 5: Bestellungen unter Verwendung der Daten. -/ | bestellungen
  /-- Z 6: Dritte zur Kontaktaufnahme veranlassen. -/ | dritteVeranlassen
  /-- Z 7: Tatsachen oder Bildaufnahmen des höchstpersönlichen Lebensbereichs wahrnehmbar machen. -/
  | hoechstpersoenlicheTatsachen
  /-- Z 8: Annäherung in einem bestimmten Umkreis. -/ | annaeherung
  deriving DecidableEq, Repr

/-- Alle Mittel nach § 382d EO. -/
def alleMittel382d : List Mittel382d :=
  [.persoenlicheKontaktaufnahme, .sonstigeKontaktaufnahme, .aufenthalt, .datenWeitergabe, .bestellungen,
   .dritteVeranlassen, .hoechstpersoenlicheTatsachen, .annaeherung]

/-- § 382f Abs 4 EO: Das Gericht kann die Gewaltpräventionsberatung nur dem Antragsgegner auftragen,
    der noch nicht daran teilgenommen hat. -/
def beratungAuftragbar (schonTeilgenommen : Bool) : Bool := !schonTeilgenommen

/-- § 382f Abs 4 EO: Ende der Frist zur Kontaktaufnahme: fünf Tage ab Erlassung. Rechnerisches
    Fristende ohne Verschiebung auf einen Werktag (wie nach § 38a Abs 12 SPG); bei einem
    Ende am Samstag, Sonntag oder Feiertag kommt die Verschiebung hinzu (`kontaktfristVerschoben`, siehe Befunde). -/
def kontaktfristEnde (erlassung : AVG.Fristen.Tag) : Nat := erlassung + 5

/-- Das verschobene Ende (materielle Frist, keine Entscheidung zu § 382f Abs 4): Der Kontakt geht an die Beratungsstelle,
    nicht an das Gericht. Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, endet die Frist am nächsten
    Werktag (§ 903 Satz 3 ABGB mit Art 5 EuFrÜb, `Grundlagen.Fristende.Regel.zivilrecht`); am Karfreitag bleibt das offen.
    Der 24. Dezember ist, anders als nach § 33 Abs 2 AVG, kein freier Tag. Der Kalender ist ein Parameter. -/
def kontaktfristVerschoben (k : Grundlagen.Fristende.Fristkalender) (erlassung : AVG.Fristen.Tag) : Grundlagen.Fristende.Ende :=
  Grundlagen.Fristende.Regel.zivilrecht.ende k (kontaktfristEnde erlassung)

/-- Das Beispiel aus Issue #16: Erlassung Montag 7. 12. 2026; rechnerisches Ende Samstag 12. 12. Ein
    Anruf bei der Beratungsstelle am Montag 14. 12. ist nach dem rechnerischen Ende verspätet, nach dem
    verschobenen Ende rechtzeitig; am Dienstag 15. 12. ist er nach beiden verspätet. Bei Erlassung am 19. 12. 2026 endet die
    Frist am Donnerstag, 24. 12.; bei Erlassung am 29. 3. 2026 rechnerisch am Karfreitag, 3. 4., offen bis Dienstag, 7. 4. -/
example :
    let e := AVG.Fristen.tagNr 2026 12 7
    let anruf := AVG.Fristen.tagNr 2026 12 14
    AVG.Fristen.wtNr (kontaktfristEnde e) = 5 ∧
    decide (anruf ≤ kontaktfristEnde e) = false ∧
    kontaktfristVerschoben Grundlagen.Fristende.kalender2026 e = .am anruf ∧
    (kontaktfristVerschoben Grundlagen.Fristende.kalender2026 e).rechtzeitig anruf = .ja ∧
    (kontaktfristVerschoben Grundlagen.Fristende.kalender2026 e).rechtzeitig (anruf + 1) = .nein ∧
    kontaktfristVerschoben Grundlagen.Fristende.kalender2026 (AVG.Fristen.tagNr 2026 12 19) = .am (AVG.Fristen.tagNr 2026 12 24) ∧
    kontaktfristVerschoben Grundlagen.Fristende.kalender2026 (AVG.Fristen.tagNr 2026 3 29) =
      .offen (AVG.Fristen.tagNr 2026 4 3) (AVG.Fristen.tagNr 2026 4 7) := by
  decide

/-- Beispiele: jeder Ausgang kommt vor (einschließlich `offen` bei unentschiedenen Wertungen). -/
example :
    kann382b { verhalten := { koerperlicherAngriff := true }, zusammenlebenUnzumutbar := .ja,
               dringendesWohnbeduerfnis := .ja } = .ja ∧
    kann382b { verhalten := { koerperlicherAngriff := true }, zusammenlebenUnzumutbar := .ja } = .offen ∧
    kann382b { verhalten := { koerperlicherAngriff := true }, zusammenlebenUnzumutbar := .ja,
               dringendesWohnbeduerfnis := .nein } = .nein ∧
    kann382b { verhalten := { psychischBeeintraechtigend := .nein }, zusammenlebenUnzumutbar := .ja,
               dringendesWohnbeduerfnis := .ja } = .nein ∧
    kann382b { verhalten := {}, zusammenlebenUnzumutbar := .ja, dringendesWohnbeduerfnis := .ja }
      = .offen ∧
    kann382c { verhalten := { drohung := true }, zusammentreffenUnzumutbar := .ja,
               schwerwiegendeInteressenGegenMittel := .nein } = .ja ∧
    kann382c { verhalten := { drohung := true }, zusammentreffenUnzumutbar := .ja } = .offen ∧
    kann382c { verhalten := { drohung := true }, zusammentreffenUnzumutbar := .ja,
               schwerwiegendeInteressenGegenMittel := .ja } = .nein ∧
    dauerZulaessig .wohnung 6 = true ∧ dauerZulaessig .wohnung 7 = false ∧
    dauerZulaessig .allgemein 12 = true ∧ dauerZulaessig .privatsphaere 13 = false ∧
    istHauptsache382b .scheidung = true ∧ istHauptsache382b .sonstiges = false ∧
    beratungAuftragbar false = true ∧ beratungAuftragbar true = false := by
  decide

/-- **Satz (Monotonie von `Verhalten.genuegt`, AP 177).** -/
theorem Verhalten.genuegt_mono {v v' : Verhalten} (h : v.Verfeinert v') :
    Grundlagen.Wertung.Wertung.Verfeinert v.genuegt v'.genuegt := by
  obtain ⟨hk, hd, hp⟩ := h
  unfold Verhalten.genuegt
  rw [← hk, ← hd]
  exact Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hp

/-- **Satz (bestimmt bleibt bestimmt, `Verhalten.genuegt`, AP 177).** -/
theorem Verhalten.genuegt_bestimmt_bleibt {v v' : Verhalten} (h : v.Verfeinert v')
    (hb : v.genuegt ≠ .offen) : v'.genuegt = v.genuegt :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (Verhalten.genuegt_mono h) hb).symm

/-- **Satz (Monotonie von `kann382b`, AP 177).** -/
theorem kann382b_mono {l l' : Lage} (h : l.Verfeinert l') :
    Grundlagen.Wertung.Wertung.Verfeinert (kann382b l) (kann382b l') := by
  obtain ⟨hv, hzl, _, hdw, ha, _⟩ := h
  unfold kann382b
  rw [← ha]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    (Grundlagen.Wertung.Wertung.und_mono (Verhalten.genuegt_mono hv)
      (Grundlagen.Wertung.Wertung.und_mono hzl hdw))

/-- **Satz (bestimmt bleibt bestimmt, `kann382b`, AP 177).** -/
theorem kann382b_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l')
    (hb : kann382b l ≠ .offen) : kann382b l' = kann382b l :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (kann382b_mono h) hb).symm

/-- **Satz (Monotonie von `kann382c`, AP 177).** -/
theorem kann382c_mono {l l' : Lage} (h : l.Verfeinert l') :
    Grundlagen.Wertung.Wertung.Verfeinert (kann382c l) (kann382c l') := by
  obtain ⟨hv, _, hzt, _, ha, hsi⟩ := h
  unfold kann382c
  rw [← ha]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    (Grundlagen.Wertung.Wertung.und_mono (Verhalten.genuegt_mono hv)
      (Grundlagen.Wertung.Wertung.und_mono hzt (Grundlagen.Wertung.Wertung.nicht_mono hsi)))

/-- **Satz (bestimmt bleibt bestimmt, `kann382c`, AP 177).** -/
theorem kann382c_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l')
    (hb : kann382c l ≠ .offen) : kann382c l' = kann382c l :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (kann382c_mono h) hb).symm

/-- **Satz (offene Interessenabwägung nach § 382c ergibt nie `ja`, AP 177):** Bleibt
    `schwerwiegendeInteressenGegenMittel` offen, liefert `kann382c` nie `ja`. -/
theorem kann382c_offene_interessen_nie_ja (l : Lage)
    (h : l.schwerwiegendeInteressenGegenMittel = .offen) : kann382c l ≠ .ja := by
  unfold kann382c
  rw [h]
  cases l.antrag <;> cases l.verhalten.genuegt <;> cases l.zusammentreffenUnzumutbar <;>
    simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.nicht,
          Grundlagen.Wertung.Wertung.ofBool]

/-- Befund: § 382b setzt einen Antrag voraus. -/
theorem kann_382b_braucht_antrag (l : Lage) (h : kann382b l = .ja) : l.antrag = true := by
  unfold kann382b at h
  cases ha : l.antrag
  · simp [ha, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool] at h
  · rfl

/-- Befund: § 382b setzt ein Verhalten nach dem Gesetz voraus (körperlicher Angriff, Drohung oder
    erhebliche psychische Beeinträchtigung). -/
theorem kann_382b_braucht_verhalten (l : Lage) (h : kann382b l = .ja) : l.verhalten.genuegt = .ja := by
  unfold kann382b at h
  cases ha : l.antrag <;> cases hv : l.verhalten.genuegt <;>
    cases hzl : l.zusammenlebenUnzumutbar <;> cases hdw : l.dringendesWohnbeduerfnis <;>
    simp [ha, hv, hzl, hdw, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool] at h
  rfl

/-- Befund: Der allgemeine Schutz nach § 382c setzt kein dringendes Wohnbedürfnis voraus: dieselbe
    Lage, die nach § 382b nicht genügt, kann nach § 382c genügen. -/
theorem allgemeiner_schutz_ohne_wohnbeduerfnis :
    ∃ l : Lage, kann382b l = .nein ∧ kann382c l = .ja :=
  ⟨{ verhalten := { drohung := true }, zusammenlebenUnzumutbar := .ja,
     zusammentreffenUnzumutbar := .ja, dringendesWohnbeduerfnis := .nein,
     schwerwiegendeInteressenGegenMittel := .nein }, by decide⟩

/-- Nicht-Leerheit von `Verhalten.genuegt_bestimmt_bleibt`: Bei körperlichem Angriff steht `ja` auch
    bei offenem `psychischBeeintraechtigend` fest und bleibt bei Entscheidung `nein`. -/
example :
    let v : Verhalten := { koerperlicherAngriff := true }
    let v' : Verhalten := { v with psychischBeeintraechtigend := .nein }
    v'.genuegt = v.genuegt :=
  Verhalten.genuegt_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _⟩ (by decide)

/-- Nicht-Leerheit von `kann382b_bestimmt_bleibt`: Fehlt der Antrag, steht `nein` trotz offener
    Wertungen fest und bleibt bei Entscheidung aller Wertungen auf `ja`. -/
example :
    let l : Lage := { verhalten := { koerperlicherAngriff := true }, antrag := false }
    let l' : Lage := { l with zusammenlebenUnzumutbar := .ja, dringendesWohnbeduerfnis := .ja }
    kann382b l' = kann382b l :=
  kann382b_bestimmt_bleibt
    ⟨⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩,
     Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl,
     Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- Nicht-Leerheit von `kann382c_bestimmt_bleibt`: Bei entgegenstehenden schwerwiegenden Interessen
    steht `nein` trotz offener Unzumutbarkeit fest und bleibt bei Entscheidung `ja`. -/
example :
    let l : Lage := { verhalten := { drohung := true }, schwerwiegendeInteressenGegenMittel := .ja }
    let l' : Lage := { l with zusammentreffenUnzumutbar := .ja }
    kann382c l' = kann382c l :=
  kann382c_bestimmt_bleibt
    ⟨⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩,
     Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
     Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- Nicht-Leerheit von `kann382c_offene_interessen_nie_ja`. -/
example :
    kann382c { verhalten := { drohung := true }, zusammentreffenUnzumutbar := .ja } ≠ .ja :=
  kann382c_offene_interessen_nie_ja _ rfl

/-- Befund: Die Höchstdauer der Verfügung zum Schutz vor Gewalt in Wohnungen ist halb so lang wie die
    des allgemeinen Schutzes und des Schutzes der Privatsphäre. -/
theorem wohnung_halb_so_lang_wie_allgemein :
    2 * hoechstdauerMonate .wohnung = hoechstdauerMonate .allgemein ∧
    hoechstdauerMonate .allgemein = hoechstdauerMonate .privatsphaere := by
  decide

/-- Befund: Jede zulässige Dauer nach § 382b ist auch nach § 382c und § 382d zulässig. -/
theorem zulaessig_wohnung_dann_auch_sonst (m : Nat) (h : dauerZulaessig .wohnung m = true) :
    dauerZulaessig .allgemein m = true ∧ dauerZulaessig .privatsphaere m = true := by
  have h' : m ≤ 6 := of_decide_eq_true h
  exact ⟨decide_eq_true (by show m ≤ 12; omega), decide_eq_true (by show m ≤ 12; omega)⟩

/-- Befund: Eine Verlängerung nach Zuwiderhandeln regelt das Gesetz nur für §§ 382c und 382d. -/
theorem verlaengerung_nur_382c_382d :
    verlaengerungNachZuwiderhandeln .wohnung = none ∧
    verlaengerungNachZuwiderhandeln .allgemein = some 12 ∧
    verlaengerungNachZuwiderhandeln .privatsphaere = some 12 := by
  decide

/-- Befund: Es gibt acht Mittel nach § 382d. -/
theorem acht_mittel_382d : alleMittel382d.length = 8 := by decide

/-- Befund: Der gerichtliche Auftrag zur Gewaltpräventionsberatung nennt dieselbe Frist zur
    Kontaktaufnahme (fünf Tage) wie das Betretungs- und Annäherungsverbot nach § 38a Abs 8 SPG, und das
    Modell rechnet sie gleich (`t + 5`). Die Verschiebung auf den nächsten Werktag nach § 126 Abs 2 ZPO ist
    hier nicht modelliert (siehe Befunde); die 14 Tage bis zur ersten Beratung sind nicht modelliert. -/
theorem beratungsfristen_wie_spg (t : AVG.Fristen.Tag) :
    kontaktfristEnde t = SPG.Betretungsverbot.kontaktfristEnde t := rfl

end AustrianLawLean.EO.Gewaltschutz

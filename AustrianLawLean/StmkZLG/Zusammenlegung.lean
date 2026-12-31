import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Flurverfassung.Fassung
import AustrianLawLean.Grundlagen.Fristende

-- Modultabelle: § 14 Abs 2 und 3, § 20 Abs 3, § 27 Abs 7 und 9, § 37 Abs 1 und 2 ZLG Stmk 1982 (Beschlüsse, Fristen, Abfindungsgrenze) | `stmk_beschlussfaehig_halbe_stunde`, `stmk_beschluss_nie_ja_bei_gleichstand`, `stmk_fuenf_grenze_nein`, `stmk_frist_samstag`

/-!
# Steiermark: Zusammenlegungsgesetz 1982 (ZLG Stmk 1982): Beschlüsse, Fristen und Abfindung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Zusammenlegungsgesetz 1982 (Gesetzesnummer `20000883`), Volltext in Kraft am 31. Dezember 2026 (Abruf
vom 30. Dezember 2026, Zwischenspeicher `GF_LrStmk_20000883_2026-12-31`). Dokumentnummern der geltenden Fassungen:
§ 14 `LST40015378` (seit 1. Jänner 2014), § 20 `LST40012698` (seit 28. Dezember 1982), § 27 `LST40015382` (seit
1. Jänner 2014), § 37 `LST40012717` (seit 28. Dezember 1982). Modelliert sind § 14 Abs 2 und 3, § 20 Abs 3 Satz 2,
§ 27 Abs 7 und 9 sowie § 37 Abs 1 und 2. Alles andere steht unter „Nicht modelliert“.

## Geltungsbeginn

* Für § 14 und § 27 gilt die Fassung seit 1. Jänner 2014 (`fassung2014`). Vor diesem Tag antwortet jede Funktion `offen`;
  die Vorfassungen (1982, 1995, 2006) sind nicht verglichen.
* Für § 20 und § 37 gilt die Stammfassung vom 28. Dezember 1982 (`fassung1982`); seit dem Inkrafttreten gibt es nach dem
  Abruf keine abweichende Vorfassung.
* Die Verfahren des Frühjahrs 2020 (COVID-19-Aussetzung 22. März bis 30. April 2020) sind nicht gesondert im Stmk Gesetz
  geregelt. Eine Frist, die diesen Zeitraum berührt, antwortet deshalb `offen` (`fruehjahr2020Beruehrt`), statt eine Antwort
  zu geben, die die Aussetzung übergehen würde.

## Lesarten

* **§ 14 Abs 2, „wenigstens die Hälfte“:** Das Modell rechnet `2 * anwesend ≥ mitglieder`. Bei neun Mitgliedern genügen
  fünf Anwesende.
* **§ 14 Abs 2, zweiter Satz:** Der Satz hebt „die erforderliche Anzahl“ nach einer halben Stunde auf, aber „ohne Rücksicht
  auf die Anzahl der Anwesenden“. Das Modell liest den Obmann als weiterhin nötig: fehlt er, ist das Ergebnis `nein`.
  Ein fehlender Hinweis auf die halbe Stunde in der Einladung steht im Wortlaut ohne Rechtsfolge: `offen`.
  Mehr Anwesende als Mitglieder ist eine unmögliche Eingabe: `offen`.
* **§ 14 Abs 3, Stimmenthaltung:** „Stimmenthaltung gilt als Ablehnung“ wird als Nein-Stimme in der Mehrheitsrechnung
  gelesen: angenommen ist ein Antrag nur, wenn die Ja-Stimmen die Nein-Stimmen und die Enthaltungen übersteigen. Gleichstand
  ist abgelehnt (Wortlaut). Eine andere Lesart (Enthaltungen fallen aus den abgegebenen Stimmen) ergibt bei einer Enthaltung
  mehr Annahmen; das Beispiel `stmk_beschluss_enthaltung` zeigt den Unterschied.
* **§ 20 Abs 3, Beginn „Übernahme“:** Nach der Rechtsprechung (VwGH 2002/07/0101) umfasst die Übernahme auch die vorläufige
  Übernahme nach § 32. Das Modell nimmt den Tag der vorläufigen Übernahme als Eingabe.
* **§ 37 Abs 1 ist eine Analogie:** Der Rechtssatz nennt § 20 Abs 3; dass er auf den Wertausgleich nach § 37 Abs 1 übertragen
  wird, ist eine Analogie und nicht durch einen Rechtssatz gedeckt. Das Modell übernimmt den Beginn dennoch.
* **§ 37 Abs 1, Wertminderung:** Ohne dauernde Wertminderung vor der Übergabe (Eingabe) gibt es keinen Ausgleich: `nein`.
* **§ 37 Abs 2, Zeitpunkt der Neubewertung:** Der Satz nennt keinen Zeitpunkt; das Modell lässt den Ausgleich jede Neubewertung
  entfallen, auch eine spätere (Lesart).
* **Zählweise der Fristen:** Der Tag der Übernahme oder der Rechtskraft zählt nicht mit. Zwei Monate sind `plusMonate`
  (Klemmregel: 31. Dezember plus zwei Monate ist 28. Februar, § 902 ABGB als Vorbild). Vier Wochen sind 28 Tage.
* **Ende an einem Tag, der nicht Werktag ist:** Das Stmk Gesetz regelt die Verschiebung eines Fristendes nicht (im Volltext
  kommt kein Wochenende und kein Feiertag vor). Das Modell rechnet deshalb beide Lesarten (mit § 33 Abs 2 AVG und Art 5
  EuFrÜb, ohne Verschiebung) über `rechtzeitigMitOderOhneVerschiebung`: `ja` bis zum rechnerischen Ende, `nein` nach dem
  verschobenen, dazwischen `offen`. Feiertage kommen aus dem Kalender des Bausteins `Grundlagen/Fristende`.
* **Tag vor dem Ereignis:** Ein Antrag vor der Übernahme oder der Rechtskraft ist `offen` (das Ereignis ist noch nicht da).
* **§ 27 Abs 7, Bezugsgrößen:** Die Grenze „fünf v. H.“ bezieht sich auf den Wert nach lit a (`anspruchAbs6a`), die Differenz
  auf den nach Abs 6 errechneten Anspruch (`anspruchNachAbs6`), die beide Eingaben sind. Die Grenze ist eingeschlossen.

## Rechtsprechung

* VwGH 12. 12. 2002, 2002/07/0101 (ECLI:AT:VWGH:2002:2002070101.X02), Rechtssatz zu § 20 Abs 3: »Unter dem Begriff der
  Übernahme der Abfindungsgrundstücke im Sinne des § 20 Abs. 3 Stmk ZLG 1982 ist auch deren vorläufige Übernahme iSd § 32
  legcit gemeint«. Auslegung über den Wortlaut hinaus; im Modell für den Beginn der zwei Monate in § 20 Abs 3 verwendet, für
  § 37 Abs 1 nur als Analogie.
* VwGH 20. 9. 2001, 98/07/0033 (ECLI:AT:VWGH:2001:1998070033.X05), Rechtssatz zu § 27: Für die Gesetzmäßigkeit der Abfindung
  kommt es »nicht auf Einzelvergleiche, sondern nur auf das Ergebnis der Gegenüberstellung der Gesamtabfindung mit dem
  gesamten Altbestand« an. Die Grenze des § 27 Abs 7 wird im Modell für eine Partei gerechnet; die Gesamtbetrachtung des
  Rechtssatzes ist dafür der Hintergrund, nicht eine Modellregel.
* Suche (Stand 31. Dezember 2026): `judikatur "ZLG Stmk 1982"` ergibt 57 VwGH-, 25 LVwG-, einen Justiz- und keinen VfGH-Treffer.
  Gelesen sind nur die 14 Rechtssätze im Zwischenspeicher, die Normen des Modells nennen; die übrigen VwGH- und LVwG-Treffer
  sind nicht gelesen. Die Suche nach den Fristen je Norm (§ 14 Abs 2 und 3, § 20 Abs 3, § 27 Abs 7 und 9, § 37) ist daher
  unvollständig; das Ergebnis ist in dieser Hinsicht nicht abgeschlossen.

## Befunde

* **Eine Frist, die an einem Samstag endet, bleibt bis zum verschobenen Ende `offen` (`stmk_frist_samstag`):** Die Übernahme am
  15. März 2027 führt bei § 37 Abs 1 zum 15. Mai 2027, einem Samstag. Nach § 33 Abs 2 AVG rückte das Ende auf Dienstag, den
  18. Mai 2027 (Pfingstmontag ist frei); ohne Verschiebung wäre es der 15. Mai. Vom 16. bis 17. Mai ist das Modell `offen`.
* **Der Wertausgleich entfällt mit einer Neubewertung (`wertausgleichBegehrbar`):** Wurde eine Neubewertung nach § 20 Abs 3
  vorgenommen, entfällt der Wertausgleich (§ 37 Abs 2), gleich wann (Lesart im Kopf). Ohne Wertminderung gibt es ihn nicht.
* **Die Grenze der Abfindung ist fünf vom Hundert des Anspruchs, nicht der Grundabfindung (`fuenfVonHundert`):** Eine Partei
  mit einem höheren Anspruch darf eine größere Differenz haben als eine mit einem niedrigeren; die Bezugsgröße wird nicht
  geschätzt, sondern eingegeben.
* **Die Schadenbeschwerde setzt eine gesetzwidrige Abfindung voraus (`schadenBeschwerdeRechtzeitig`):** Ist die Gesetzwidrigkeit
  `nein`, ist die Beschwerde `nein`; ist sie noch `offen`, bleibt das Ergebnis höchstens `offen` (Kleene-Verknüpfung `und`).

## Nicht modelliert

* § 14 Abs 1 (Einberufung auf Verlangen binnen zwei Wochen, Stattfinden binnen drei Wochen): Ordnungsfrist ohne genannte
  Rechtsfolge; nicht gerechnet.
* § 14 Abs 2 dritter Satz (Ausschuss: Obmann und Hälfte der Mitglieder oder Ersatzmitglieder, ohne Halbstundenregel).
* § 14 Abs 4 bis 7 (Stimmrecht der Miteigentümer, Genehmigung von Verträgen durch die Agrarbehörde, Teilnahme der Gemeinden).
* § 17, § 18, § 20 Abs 1, 2 und 4 (Bewertung und Bewertungsplan, Wert der Waldbestände).
* § 21 bis § 26 (gemeinsame Maßnahmen und Anlagen, Umweltverträglichkeitsprüfung, Beiträge, Neuordnung, Sicherung).
* § 27 Abs 1 bis 6, 8, 10 und 11 (Anrechnung der Grundaufbringung, Geldabfindung nach Zustimmung, Teilungen der
  Miteigentümer, Betriebserfolg, Ersatz durch das Land); § 27 Abs 7 zweiter Satz (Wertänderungen nach § 20 Abs 3 werden
  nicht in die Grenze eingerechnet).
* § 28 (Grundstücke mit besonderem Wert), § 29 bis § 31 (Bewertung der Abfindungen, Anpassung der Geldausgleiche mit einem
  bescheidmäßigen Faktor, Zusammenlegungsplan).
* § 32 bis § 36 (vorläufige Übernahme, Pacht und Miete nach § 35 mit eigenen Fristen aus dem Pachtjahr, Ausführung).
* § 37 Abs 1 Satz 2 (Ausgleich in Grund oder Geld), § 38 (Ausgleichungen und Aufwandersatz), § 39 bis § 48 (Weingärten, Wald, Flurbereinigung).
* § 49 bis § 63 (Behörde, Verfahren, Grundbuch, Vermessung), § 64 bis § 66 (Umlage der Kosten: die Zahlungsfrist des § 64
  Abs 1 mit drei Monaten und die Frist des Abs 2 mit sechs Monaten sind noch nicht gerechnet).
* § 67 (Strafe bis 3 750 Euro), § 68 bis § 71 (eigener Wirkungsbereich, Gemeinschaftsrecht, Inkrafttreten der Novellen).

-/

namespace AustrianLawLean.StmkZLG.Zusammenlegung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Fassung (ausFassung)

/-- Zahl `JJJJMMTT` eines Datums, für die Fassungsprüfung. -/
def zahl (d : Datum) : Nat := d.jahr * 10000 + d.monat * 100 + d.tag

/-- Fassung seit dem 1. Jänner 2014 (§ 14 und § 27). -/
def fassung2014 : Nat := 20140101

/-- Stammfassung vom 28. Dezember 1982 (§ 20 und § 37). -/
def fassung1982 : Nat := 19821228

/-- Die Zeit der COVID-19-Aussetzung 22. März bis 30. April 2020 berührt den Zeitraum von `beginn` bis `ende`. -/
def fruehjahr2020Beruehrt (beginn ende : Datum) : Bool :=
  decide (zahl beginn ≤ 20200430 ∧ 20200322 ≤ zahl ende)

/-- Frist, die mit dem rechnerischen Tag `ende` endet; `tag` ist der Tag der Handlung. Vor dem Ereignis (`beginn`) und in der
COVID-Zeit ist das Ergebnis `offen`. Sonst entscheidet `rechtzeitigMitOderOhneVerschiebung`: `ja` bis zum rechnerischen Ende,
`nein` nach dem verschobenen (Feiertage aus dem Kalender des Bausteins), dazwischen `offen` (Lesart im Dateikopf). -/
def fristWahrung (beginn ende tag : Datum) : Wertung :=
  if fruehjahr2020Beruehrt beginn ende then .offen
  else if Datum.lt tag beginn then .offen
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende tag

/-! ## § 14: Vollversammlung und Beschluss -/

/-- § 14 Abs 2: Die Vollversammlung ist beschlußfähig, wenn der Obmann und wenigstens die Hälfte ihrer Mitglieder bzw. deren
bevollmächtigte Vertreter anwesend sind (`2 * anwesend ≥ mitglieder`). Nach Abwarten einer halben Stunde ist sie „ohne
Rücksicht auf die Anzahl der Anwesenden“ beschlußfähig, wenn die Einladung darauf hinweist (zweiter Satz). Das Ergebnis
`nein` bedeutet: jetzt nicht beschlußfähig; ob nach einer halben Stunde, siehe die übrigen Fälle. -/
def beschlussfaehigJetzt (stichtag : Datum) (mitglieder anwesend : Nat) (obmannDa halbeStundeAbgewartet hinweisInEinladung : Bool) :
    Wertung :=
  ausFassung fassung2014 (zahl stichtag)
    (if decide (anwesend > mitglieder) then .offen
     else if !obmannDa then .nein
     else if decide (mitglieder ≤ 2 * anwesend) then .ja
     else if !halbeStundeAbgewartet then .nein
     else if !hinweisInEinladung then .offen
     else .ja)

/-- § 14 Abs 3: Die Beschlüsse werden mit einfacher Mehrheit der abgegebenen Stimmen gefaßt. Der Obmann stimmt mit; bei
Stimmengleichheit gilt der Antrag als abgelehnt; Stimmenthaltung gilt als Ablehnung. Lesart: eine Enthaltung zählt wie eine
Nein-Stimme, der Antrag ist angenommen, wenn `ja > nein + enthaltung`. Die Zahlen zählen den Obmann mit. -/
def beschlussAngenommen (stichtag : Datum) (ja nein enthaltung : Nat) : Wertung :=
  ausFassung fassung2014 (zahl stichtag) (if decide (nein + enthaltung < ja) then .ja else .nein)

/-! ## § 20 Abs 3 und § 37: Fristen von zwei Monaten nach der Übernahme -/

/-- § 20 Abs 3 Satz 2: Anträge der Parteien auf Neubewertung sind spätestens zwei Monate nach der Übernahme der
Grundabfindungen zu stellen. Die Frist läuft bis zum Tag gleicher Zahl zwei Monate später (`plusMonate`, Klemmregel).
`uebernahme` ist die Übernahme, einschließlich der vorläufigen (VwGH 2002/07/0101). -/
def neubewertungsantragRechtzeitig (uebernahme tag : Datum) : Wertung :=
  ausFassung fassung1982 (zahl tag) (fristWahrung uebernahme (Datum.plusMonate uebernahme 2) tag)

/-- § 37 Abs 1 und 2: Der neue Eigentümer kann binnen zwei Monaten nach der Übernahme einen nachträglichen Wertausgleich
begehren. Dieser entfällt, wenn eine Neubewertung (§ 20 Abs 3) vorgenommen wird (Abs 2). Lesart: „vorgenommen“ heißt
vor dem Begehren; das ist `neubewertung`, eine Tatsache ohne Voreinstellung. -/
def wertausgleichBegehrbar (uebernahme tag : Datum) (wertminderung neubewertung : Bool) : Wertung :=
  ausFassung fassung1982 (zahl tag)
    (if !wertminderung then .nein
     else if neubewertung then .nein
     else fristWahrung uebernahme (Datum.plusMonate uebernahme 2) tag)

/-! ## § 27: Grenze der Abfindung und Schadenbeschwerde -/

/-- § 27 Abs 7 erster Satz: Der Unterschied zwischen dem nach Abs 6 errechneten Abfindungsanspruch und dem Wert der
Grundabfindung darf nicht mehr als fünf v. H. des Wertes des gemäß Abs 6 lit a ermittelten Abfindungsanspruches betragen
(`100 * Differenz ≤ 5 * anspruchAbs6a`, die Grenze ist eingeschlossen). Die Eingaben haben dieselbe Einheit (etwa Cent). -/
def fuenfVonHundert (stichtag : Datum) (anspruchNachAbs6 anspruchAbs6a grundabfindung : Nat) : Wertung :=
  let diff := if anspruchNachAbs6 ≤ grundabfindung then grundabfindung - anspruchNachAbs6 else anspruchNachAbs6 - grundabfindung
  ausFassung fassung2014 (zahl stichtag) (if decide (100 * diff ≤ 5 * anspruchAbs6a) then .ja else .nein)

/-- § 27 Abs 9: War die Abfindung gesetzwidrig, kann die Partei den Schaden innerhalb von vier Wochen ab Eintritt der
Rechtskraft des Zusammenlegungsplanes mit Beschwerde an das Landesverwaltungsgericht begehren. Lesart: der Tag der
Rechtskraft zählt nicht mit (28 Tage). Ist die Gesetzwidrigkeit `nein`, ist das `nein`; `offen` bleibt `offen`, `und`. -/
def schadenBeschwerdeRechtzeitig (rechtskraft tag : Datum) (gesetzwidrig : Wertung) : Wertung :=
  ausFassung fassung2014 (zahl tag)
    (Wertung.und gesetzwidrig (fristWahrung rechtskraft (Datum.plusTage rechtskraft 28) tag))

/-! ## Beispiele und Sätze -/

/-- § 14 Abs 2: neun Mitglieder, fünf Anwesende und der Obmann genügen, vier nicht. -/
theorem stmk_beschlussfaehig_fuenf : beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 5 true false false = .ja := by decide

theorem stmk_beschlussfaehig_vier : beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 4 true false false = .nein := by decide

/-- § 14 Abs 2, zweiter Satz: nach der halben Stunde mit Hinweis genügt der Obmann allein. -/
theorem stmk_beschlussfaehig_halbe_stunde :
    beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 1 true true true = .ja := by decide

/-- § 14 Abs 2, zweiter Satz ohne Obmann: auch nach der halben Stunde ist das `nein` (Lesart). -/
theorem stmk_beschlussfaehig_ohne_obmann :
    beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 5 false true true = .nein := by decide

/-- Mehr Anwesende als Mitglieder ist unmöglich: `offen`. -/
theorem stmk_beschlussfaehig_unmoeglich :
    beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 20 true false false = .offen := by decide

/-- § 14 Abs 3: drei Ja gegen zwei Nein ist angenommen; zwei gegen zwei ist abgelehnt (Gleichstand). -/
theorem stmk_beschluss_beispiel : beschlussAngenommen ⟨2027, 1, 5⟩ 3 2 0 = .ja := by decide

theorem stmk_beschluss_gleich : beschlussAngenommen ⟨2027, 1, 5⟩ 2 2 0 = .nein := by decide

/-- Lesart der Enthaltung: drei Ja, zwei Nein und eine Enthaltung sind abgelehnt; ohne die Enthaltung wäre es angenommen. -/
theorem stmk_beschluss_enthaltung : beschlussAngenommen ⟨2027, 1, 5⟩ 3 2 1 = .nein := by decide

theorem stmk_beschluss_enthaltung_ohne : beschlussAngenommen ⟨2027, 1, 5⟩ 3 2 0 = .ja := by decide

/-- Vor dem 1. Jänner 2014 ist jede Aussage zu § 14 `offen` (Geltungsbeginn). -/
theorem stmk_beschluss_vor_2014 : beschlussAngenommen ⟨2013, 12, 31⟩ 3 0 0 = .offen := by decide

/-- Allgemein: bei Gleichstand ist ein Antrag nie angenommen, für jede Zahl von Ja- und Nein-Stimmen und jede Zahl von
Enthaltungen (am 5. Jänner 2027). -/
theorem stmk_beschluss_nie_ja_bei_gleichstand (n e : Nat) : beschlussAngenommen ⟨2027, 1, 5⟩ n n e ≠ .ja := by
  have hk : AustrianLawLean.Flurverfassung.Fassung.fassungGilt fassung2014 (zahl ⟨2027, 1, 5⟩) = true := by decide
  have hn : ¬ (n + e < n) := by omega
  simp [beschlussAngenommen, ausFassung, hk, hn]

/-- Zwei Monate nach der Übernahme am 4. Jänner 2027 (Montag) enden am 4. März 2027: am Tag selbst gewahrt. -/
theorem stmk_neubewertung_beispiel :
    neubewertungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = .ja := by decide

/-- Acht Tage nach dem Ende am 4. März 2027 ist die Frist versäumt: `nein`. -/
theorem stmk_neubewertung_versaeumt :
    neubewertungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 12⟩ = .nein := by decide

/-- Frist am Samstag: Die Übernahme am 15. März 2027 führt zum 15. Mai 2027 (Samstag). Der 16. Mai ist `offen`. -/
theorem stmk_frist_samstag : wertausgleichBegehrbar ⟨2027, 3, 15⟩ ⟨2027, 5, 16⟩ true false = .offen := by decide

/-- Eine Neubewertung vor dem Begehren nimmt den Wertausgleich: `nein`, auch innerhalb der Frist. -/
theorem stmk_wertausgleich_neubewertung :
    wertausgleichBegehrbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true true = .nein := by decide

theorem stmk_wertausgleich_frist_ja :
    wertausgleichBegehrbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true false = .ja := by decide

/-- Ohne dauernde Wertminderung gibt es keinen Ausgleich, auch innerhalb der Frist. -/
theorem stmk_wertausgleich_ohne_minderung :
    wertausgleichBegehrbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ false false = .nein := by decide

/-- § 27 Abs 7: genau fünf vom Hundert (500 bei 10 000) ist erlaubt, 501 nicht. -/
theorem stmk_fuenf_grenze_ja :
    fuenfVonHundert ⟨2027, 1, 5⟩ 10000 10000 10500 = .ja := by decide

theorem stmk_fuenf_grenze_nein :
    fuenfVonHundert ⟨2027, 1, 5⟩ 10000 10000 10501 = .nein := by decide

/-- Die Grenze hängt am Anspruch nach lit a: bei 8 000 sind nur 400 zulässig, bei 20 000 sind es 1 000. -/
theorem stmk_fuenf_bezug : fuenfVonHundert ⟨2027, 1, 5⟩ 10000 8000 10500 = .nein := by decide

theorem stmk_fuenf_bezug_gross : fuenfVonHundert ⟨2027, 1, 5⟩ 10000 20000 10500 = .ja := by decide

/-- § 27 Abs 9: ohne gesetzwidrige Abfindung gibt es die Beschwerde nicht (`nein`). Mit ihr läuft die Frist 28 Tage ab dem
Tag der Rechtskraft; am 1. Februar 2027 endet sie, danach ist sie (ohne Verschiebung) `nein`. -/
theorem stmk_schaden_nicht_gesetzwidrig :
    schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 20⟩ .nein = .nein := by decide

theorem stmk_schaden_frist_ja :
    schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 20⟩ .ja = .ja := by decide

theorem stmk_schaden_versaeumt :
    schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 12⟩ .ja = .nein := by decide

/-- Die COVID-19-Aussetzung (22. März bis 30. April 2020) macht jede Frist, die sie berührt, `offen`. -/
theorem stmk_frist_fruehjahr_2020 :
    neubewertungsantragRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 5, 2⟩ = .offen := by decide

end AustrianLawLean.StmkZLG.Zusammenlegung

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Flurverfassung.Fassung
import AustrianLawLean.Flurverfassung.Fristen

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
* Frühjahr 2020: Berührt eine Frist die Zeit vom 22. März bis 30. April 2020 (geprüft am verschobenen Ende), rechnet der
  Baustein `Flurverfassung.Fristen.mitCovid2020` beide Enden (ungehemmt und neu ab 1. Mai 2020); dazwischen `offen`.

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
* **Ende an einem Tag, der nicht Werktag ist:** Das Stmk Gesetz sagt dazu nichts. Vor der Agrarbehörde gilt das AVG (§ 1
  AgrVG 1950, `NOR40151826`), und § 51 Abs 2 ZLG weist ihr die Anträge nach § 37 zu; für die Beschwerde nach § 27 Abs 9 gilt
  über § 17 VwGVG § 33 AVG. Das Ende rückt daher auf den nächsten Werktag (§ 33 Abs 2 AVG), gerechnet mit dem Baustein
  `Flurverfassung.Fristen`, den auch die anderen Flurverfassungsgesetze nutzen. Für Fristen vor 2000 rechnet er nicht (`offen`).
* **Aufgabe oder Einlangen:** Bei den Fristen des § 20 Abs 3, § 37 Abs 1 und § 27 Abs 9 ist `tag` der Tag, an dem der
  Antrag oder die Beschwerde zur Post gegeben oder sonst eingebracht wird: Die Tage des Postlaufs zählen nicht in die Frist
  (§ 33 Abs 3 AVG, für die Beschwerde über § 17 VwGVG). Lesart: Sie sind verfahrensrechtliche Fristen; als materiellrechtliche
  Fristen käme es auf das Einlangen an.
* **§ 27 Abs 9, wessen Rechtskraft:** `rechtskraft` ist der Tag, an dem der Zusammenlegungsplan gegenüber der Partei rechtskräftig
  wird, die den Schaden begehrt, nicht der Tag, an dem ihn niemand mehr anfechten kann (VwGH 98/07/0030). Der Rechtssatz erging zur
  früheren Fassung, die nach seinem Wortlaut auf die formelle Rechtskraft abstellte; heute steht dort „ab Eintritt der Rechtskraft
  des Zusammenlegungsplanes“. Dass er weiter gilt, ist eine Lesart; die Gegenlesart (Rechtskraft gegenüber allen Parteien)
  ließe die Frist später beginnen.
* **Antrag vor dem Ereignis:** Der Text nennt nur ein Ende („spätestens“, „binnen“); ein früherer Antrag ist nicht verspätet.
* **Anwesende und Obmann:** `anwesend` zählt den Obmann mit; wie Miteigentümer zählen (§ 14 Abs 4), rechnet das Modell nicht,
  `mitglieder` und `anwesend` sind schon so gezählt einzugeben (Annahme).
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
* VwGH 19. 3. 1998, 98/07/0030 (ECLI:AT:VWGH:1998:1998070030.X05), Rechtssatz zu § 27 Abs 9 (frühere Fassung): Der Absatz meint
  »den Eintritt der formellen Rechtskraft gegenüber der einzelnen Verfahrenspartei«; ebenso X02. Nach X01 ist die Frist nicht
  gehemmt, solange die Abfindung nicht übergeben ist.
* Suche (Stand 31. Dezember 2026, Rechtssätze nach Norm): § 14 und § 37 je 0 Treffer (VwGH, LVwG); § 20 zwei Treffer (VwGH) und
  0 (LVwG); § 27 23 Treffer (VwGH) und drei (LVwG), alle gelesen. Zur Rechnung der Grenze von fünf v. H. fand sich darin nichts.
  Die Entscheidungstexte des VwGH sind nicht durchsucht.

## Befunde

* **Endet die Frist an einem Samstag, rückt das Ende (`stmk_frist_samstag`):** Die Übernahme am 15. März 2027 führt bei § 37
  Abs 1 zum 15. Mai 2027, einem Samstag. Nach § 33 Abs 2 AVG ist der letzte Tag Dienstag, der 18. Mai 2027 (Pfingstmontag ist
  frei).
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
* § 56 Abs 2 (Geldvergütung, Antrag binnen zwei Monaten nach der Übernahme).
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
open AustrianLawLean.Flurverfassung.Fristen (antragRechtzeitig vierWochenRechtzeitig)

/-- Zahl `JJJJMMTT` eines Datums, für die Fassungsprüfung. -/
def zahl (d : Datum) : Nat := d.jahr * 10000 + d.monat * 100 + d.tag

/-- Fassung seit dem 1. Jänner 2014 (§ 14 und § 27). -/
def fassung2014 : Nat := 20140101

/-- Stammfassung vom 28. Dezember 1982 (§ 20 und § 37). -/
def fassung1982 : Nat := 19821228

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
Grundabfindungen zu stellen (Ende nach § 33 Abs 2 AVG; `tag`: Postaufgabe oder Einbringung, § 33 Abs 3 AVG). `uebernahme` ist die Übernahme, einschließlich der vorläufigen
(VwGH 2002/07/0101). -/
def neubewertungsantragRechtzeitig (uebernahme tag : Datum) : Wertung :=
  ausFassung fassung1982 (zahl tag) ((antragRechtzeitig uebernahme tag).getD .offen)

/-- § 37 Abs 1 und 2: Der neue Eigentümer kann binnen zwei Monaten nach der Übernahme einen nachträglichen Wertausgleich
begehren (`tag`: Postaufgabe oder Einbringung, § 33 Abs 3 AVG). Dieser entfällt, wenn eine Neubewertung (§ 20 Abs 3) vorgenommen wird (Abs 2). Lesart: Der Satz nennt keinen
Zeitpunkt, `neubewertung` erfasst jede Neubewertung, auch eine spätere. -/
def wertausgleichBegehrbar (uebernahme tag : Datum) (wertminderung neubewertung : Bool) : Wertung :=
  ausFassung fassung1982 (zahl tag)
    (if !wertminderung then .nein
     else if neubewertung then .nein
     else (antragRechtzeitig uebernahme tag).getD .offen)

/-! ## § 27: Grenze der Abfindung und Schadenbeschwerde -/

/-- § 27 Abs 7 erster Satz: Der Unterschied zwischen dem nach Abs 6 errechneten Abfindungsanspruch und dem Wert der
Grundabfindung darf nicht mehr als fünf v. H. des Wertes des gemäß Abs 6 lit a ermittelten Abfindungsanspruches betragen
(`100 * Differenz ≤ 5 * anspruchAbs6a`, die Grenze ist eingeschlossen). Die Eingaben haben dieselbe Einheit (etwa Cent).
Da Abs 6 lit b den Wert nach lit a nur verringert, ist ein Anspruch nach Abs 6 über dem nach lit a eine unmögliche Eingabe
(`offen`). -/
def fuenfVonHundert (stichtag : Datum) (anspruchNachAbs6 anspruchAbs6a grundabfindung : Nat) : Wertung :=
  let diff := if anspruchNachAbs6 ≤ grundabfindung then grundabfindung - anspruchNachAbs6 else anspruchNachAbs6 - grundabfindung
  ausFassung fassung2014 (zahl stichtag)
    (if anspruchAbs6a < anspruchNachAbs6 then .offen else if decide (100 * diff ≤ 5 * anspruchAbs6a) then .ja else .nein)

/-- § 27 Abs 9: War die Abfindung gesetzwidrig, kann die Partei den Schaden innerhalb von vier Wochen ab Eintritt der
Rechtskraft des Zusammenlegungsplanes mit Beschwerde an das Landesverwaltungsgericht begehren. `rechtskraft` ist der Tag der
Rechtskraft gegenüber dieser Partei (VwGH 98/07/0030, Lesart im Kopf). `tag`: Postaufgabe oder Einbringung der Beschwerde
(§ 33 Abs 3 AVG). Lesart: der Tag der Rechtskraft zählt nicht mit (28 Tage, Ende nach § 33 Abs 2 AVG); die Fassung richtet sich nach dem Tag der Rechtskraft. Ist die Gesetzwidrigkeit `nein`, ist das `nein`; `offen` bleibt `offen`, `und`. -/
def schadenBeschwerdeRechtzeitig (rechtskraft tag : Datum) (gesetzwidrig : Wertung) : Wertung :=
  ausFassung fassung2014 (zahl rechtskraft) (Wertung.und gesetzwidrig (vierWochenRechtzeitig rechtskraft tag))

/-! ## Beispiele und Sätze -/

/-- § 14 Abs 2: neun Mitglieder, fünf Anwesende und der Obmann genügen, vier nicht. -/
theorem stmk_beschlussfaehig_fuenf : beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 5 true false false = .ja := by decide +kernel

theorem stmk_beschlussfaehig_vier : beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 4 true false false = .nein := by decide +kernel

/-- § 14 Abs 2, zweiter Satz: nach der halben Stunde mit Hinweis genügt der Obmann allein. -/
theorem stmk_beschlussfaehig_halbe_stunde :
    beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 1 true true true = .ja := by decide +kernel

/-- § 14 Abs 2, zweiter Satz ohne Obmann: auch nach der halben Stunde ist das `nein` (Lesart). -/
theorem stmk_beschlussfaehig_ohne_obmann :
    beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 5 false true true = .nein := by decide +kernel

/-- Mehr Anwesende als Mitglieder ist unmöglich: `offen`. -/
theorem stmk_beschlussfaehig_unmoeglich :
    beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 20 true false false = .offen := by decide +kernel

/-- § 14 Abs 3: drei Ja gegen zwei Nein ist angenommen; zwei gegen zwei ist abgelehnt (Gleichstand). -/
theorem stmk_beschluss_beispiel : beschlussAngenommen ⟨2027, 1, 5⟩ 3 2 0 = .ja := by decide +kernel

theorem stmk_beschluss_gleich : beschlussAngenommen ⟨2027, 1, 5⟩ 2 2 0 = .nein := by decide +kernel

/-- Lesart der Enthaltung: drei Ja, zwei Nein und eine Enthaltung sind abgelehnt; ohne die Enthaltung wäre es angenommen. -/
theorem stmk_beschluss_enthaltung : beschlussAngenommen ⟨2027, 1, 5⟩ 3 2 1 = .nein := by decide +kernel

theorem stmk_beschluss_enthaltung_ohne : beschlussAngenommen ⟨2027, 1, 5⟩ 3 2 0 = .ja := by decide +kernel

/-- Vor dem 1. Jänner 2014 ist jede Aussage zu § 14 `offen` (Geltungsbeginn). -/
theorem stmk_beschluss_vor_2014 : beschlussAngenommen ⟨2013, 12, 31⟩ 3 0 0 = .offen := by decide +kernel

/-- Allgemein: bei Gleichstand ist ein Antrag nie angenommen, für jede Zahl von Ja- und Nein-Stimmen und jede Zahl von
Enthaltungen (am 5. Jänner 2027). -/
theorem stmk_beschluss_nie_ja_bei_gleichstand (n e : Nat) : beschlussAngenommen ⟨2027, 1, 5⟩ n n e ≠ .ja := by
  have hk : AustrianLawLean.Flurverfassung.Fassung.fassungGilt fassung2014 (zahl ⟨2027, 1, 5⟩) = true := by decide +kernel
  have hn : ¬ (n + e < n) := by omega
  simp [beschlussAngenommen, ausFassung, hk, hn]

/-- Zwei Monate nach der Übernahme am 4. Jänner 2027 (Montag) enden am 4. März 2027: am Tag selbst gewahrt. -/
theorem stmk_neubewertung_beispiel :
    neubewertungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = .ja := by decide +kernel

/-- Acht Tage nach dem Ende am 4. März 2027 ist die Frist versäumt: `nein`. -/
theorem stmk_neubewertung_versaeumt :
    neubewertungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 12⟩ = .nein := by decide +kernel

/-- Frist am Samstag: Die Übernahme am 15. März 2027 führt zum 15. Mai 2027 (Samstag), verschoben auf den 18. Mai. -/
theorem stmk_frist_samstag : wertausgleichBegehrbar ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ true false = .ja ∧
    wertausgleichBegehrbar ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ true false = .nein := by decide +kernel

example : neubewertungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = .nein := by decide +kernel
example : schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ .ja = .ja ∧
    schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ .ja = .nein := by decide +kernel
/-- Rechtskraft vor 2014: Vorfassung, `offen`. -/
example : schadenBeschwerdeRechtzeitig ⟨2013, 12, 20⟩ ⟨2014, 1, 7⟩ .ja = .offen := by decide +kernel

/-- Eine Neubewertung nimmt den Wertausgleich: `nein`, auch innerhalb der Frist. -/
theorem stmk_wertausgleich_neubewertung :
    wertausgleichBegehrbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true true = .nein := by decide +kernel

theorem stmk_wertausgleich_frist_ja :
    wertausgleichBegehrbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true false = .ja := by decide +kernel

/-- Ohne dauernde Wertminderung gibt es keinen Ausgleich, auch innerhalb der Frist. -/
theorem stmk_wertausgleich_ohne_minderung :
    wertausgleichBegehrbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ false false = .nein := by decide +kernel

/-- § 27 Abs 7: genau fünf vom Hundert (500 bei 10 000) ist erlaubt, 501 nicht. -/
theorem stmk_fuenf_grenze_ja :
    fuenfVonHundert ⟨2027, 1, 5⟩ 10000 10000 10500 = .ja := by decide +kernel

theorem stmk_fuenf_grenze_nein :
    fuenfVonHundert ⟨2027, 1, 5⟩ 10000 10000 10501 = .nein := by decide +kernel

/-- Die Grenze hängt am Anspruch nach lit a: bei 8 000 sind nur 400 zulässig, bei 20 000 sind es 1 000; ein Anspruch nach Abs 6 über lit a ist `offen`. -/
theorem stmk_fuenf_bezug : fuenfVonHundert ⟨2027, 1, 5⟩ 8000 8000 8401 = .nein := by decide +kernel

theorem stmk_fuenf_bezug_gross : fuenfVonHundert ⟨2027, 1, 5⟩ 10000 20000 10500 = .ja ∧
    fuenfVonHundert ⟨2027, 1, 5⟩ 10000 8000 10500 = .offen := by decide +kernel

/-- § 27 Abs 9: ohne gesetzwidrige Abfindung gibt es die Beschwerde nicht (`nein`). Mit ihr läuft die Frist 28 Tage ab dem
Tag der Rechtskraft; am 1. Februar 2027 endet sie. -/
theorem stmk_schaden_nicht_gesetzwidrig :
    schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 20⟩ .nein = .nein := by decide +kernel

theorem stmk_schaden_frist_ja :
    schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 20⟩ .ja = .ja := by decide +kernel

theorem stmk_schaden_versaeumt :
    schadenBeschwerdeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 12⟩ .ja = .nein := by decide +kernel

/-- Berührt eine Frist die COVID-19-Aussetzung 2020, ist der Tag nach dem ungehemmten Ende `offen`. -/
theorem stmk_frist_fruehjahr_2020 :
    neubewertungsantragRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 6, 2⟩ = .offen := by decide +kernel

end AustrianLawLean.StmkZLG.Zusammenlegung

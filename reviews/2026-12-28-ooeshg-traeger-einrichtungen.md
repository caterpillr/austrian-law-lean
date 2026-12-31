# Review: Oö. SHG, Kostenersatz zwischen Trägern und private Pflegeeinrichtungen (28. 12. 2026)

Unabhängige semantische Gegenprüfung von `OoeSHG/Traegerersatz.lean`, `OoeSHG/Einrichtungen.lean` und `Fragen/OoeSozialhilfeTraeger.lean`, erst am
Gesetzestext, dann am Modell. Die fünf Fragen und die Grenztage des Prüfblatts gehen nach eigener Rechnung so aus wie im Modell (Vorbehalte unten).
Lean-Stichproben zu 1, 4, 5, 6, 7 und 10 ausgeführt. Keine Rechtsauskunft.

## Funde

1. **Hoch: `neutrale_zeit_wels` gibt den Sachverhalt von Ro 2014/10/0012 falsch wieder.** Der Docstring sagt „gerechnet mit den Tagen des Sachverhalts“.
   Laut Volltext dauerte der Aufenthalt vom 10. März bis **15. Juli** 2011, die Hilfe (Pflegeeltern) begann am 15. Juli, nicht am 11. Juli.
   Verschoben um sieben Jahre: 127 neutrale Tage (nicht 123), 54 Tage im festen Fenster (nicht 58); Fensterbeginn 10. 9. 2017 und 181 Tage bleiben.
   Ebenso in der Grenztage-Tabelle des Prüfblatts. Zu korrigieren sind Daten, Zahlen und Satz.
2. **Mittel: Reichweite der Entscheidung.** Die Verlängerung des Fensters hat der VwGH nicht ausgesprochen; sie folgt nur aus seinem Ergebnis (54 < 150). Der Kopf
   sagt das, der Docstring nennt `neutrale_zeit_wels` trotzdem „Rechtsprechungssatz“: als Folgerung aus dem Ergebnis kennzeichnen. Außerdem fehlt überall, dass
   es um volle Erziehung nach dem Oö. JWG ging (§§ 41 bis 44 Oö. SHG nur über § 45 Abs 2 JWG, mit Maßgabe zu Z 1), nicht um Sozialhilfe.
3. **Mittel: `ohne_grund_keine_untersagung` behauptet „Ein Mangel allein genügt nicht“.** § 64e Abs 3: Bei ernstlicher und erheblicher Gefährdung durch einen Mangel
   *hat* die Behörde ohne Verfahren Maßnahmen zu treffen und binnen vier Wochen über die Untersagung zu entscheiden. Beispiel: gefährlicher Mangel, kein Auftrag:
   `darfUntersagen false false false` liefert `some false`. Abs 3 Satz 1 als Eingabe aufnehmen oder Ergebnis und Docstring auf Abs 2 beschränken.
4. **Mittel: `kostenErsatzfaehig` verneint am Monatsende zu hart.** Anzeige 31. 8. 2026, Kosten vom 28. 2. 2026: `.nein`. Sechs Monate vor dem 31. 8. zurückgerechnet
   ist der 28. 2. (so `monateZurueck`), also der Grenztag, der sonst `offen` ist. Das Modell addiert vorwärts (`kostentag.plusMonate 6`) und nennt diese Zählweise nicht.
5. **Mittel: `kuendigungWirksam` rechnet die Rückwärtsfrist starr.** Der 31. 8. 2025 ist ein Sonntag; Erklärung am 1. 9. 2025 zum 31. 12. 2025 ergibt `some false`.
   `meldungRechtzeitig` lässt denselben Fall `offen`. Entweder auch hier offen oder als Lesart mit Gegenlesart ausweisen; außerdem sagen, ob `tag` der Zugang ist.
6. **Mittel: Befund „Pflegebedürftige chronisch Kranke zählen mit“ (`chronisch_krank_zaehlt`) ist ein Umkehrschluss.** Abs 3 Z 8 nennt lit c nicht, aber Z 1 nimmt
   „Aufenthalte in stationären Einrichtungen“ aus. Ist die Wohnform nach § 12 Abs 2 Z 2 lit c stationär, bleibt sie außer Betracht. `.chronischKrankenwohnen` sollte
   `.offen` sein oder die Annahme „nicht stationär“ in Konstruktor und Befund tragen.
7. **Niedrig: `pflichtDauert true false _ = true`,** auch wenn drei Monate keine Hilfe geleistet wurde (Abs 2 Satz 2). `pflichtErloschen` ist nicht verbunden, der
   Docstring nennt die Schranke nicht.
8. **Niedrig: COVID-Grenze.** `stand ⟨2019,9,21⟩ none ⟨2020,3,24⟩` = `giltAlsAnerkannt`, `antrag44Rechtzeitig ⟨2019,7,21⟩ ⟨2020,3,24⟩` = `.nein`. Beide Enden fallen
   auf Samstag, 21. 3. 2020, rücken auf den 23. 3. und laufen so in den Zeitraum ab 22. 3.; nach der eigenen Regel des Moduls wäre das `offen`.
9. **Niedrig: `@key p43/abs1` deckt Satz 2 mit ab** (Änderungen binnen sechs Monaten mitteilen), der nicht modelliert ist: als `@nicht-modelliert` führen oder umsetzen.
10. **Niedrig: Kopfaussage zum Geltungsbeginn ist zu weit.** `bescheidInFrist ⟨2019,3,4⟩ ⟨2019,3,5⟩` = `.ja`, obwohl § 64e erst ab 1. 10. 2020 gilt; auch `zuGenehmigen`,
    `berichtSpaetestens`, `rahmenCent` sowie `ersatzCent41`, `pflichtDauert`, `pflichtErloschen`, `bleibtAusserBetracht`, `sonderfall` haben keine Datumssperre.
11. **Niedrig: `sonderfall` presst § 41 in `greift41 : Bool`.** Ist der Aufenthalt nach § 41 offen, führt `false` zu `.herkunftsbereich`. Eine `Wertung` durchreichen.
    § 42 Abs 3 ist als nicht modelliert genannt, `.leistender` setzt also voraus, dass kein Fall des § 31 Abs 4 vorliegt (im Docstring sagen).
12. **Niedrig: Altfälle.** § 70 Abs 6 (Kostenträger nach dem SHG 1973 bleibt bis zu drei Monaten Unterbrechung) wirkt auch auf heutige Leistungen und fehlt unter
    „Nicht modelliert“. `ersatzpflicht41`/`fensterBeginn`: sagen, dass `hilfe` der Beginn der Hilfe ist; sonst wandert das Fenster entgegen § 41 Abs 2 mit.
13. **Niedrig: Begründungstexte.** `@nicht-modelliert p64f/abs6` sagt „in der Bewilligung“; der Text ordnet eine Anzeige an die Landesregierung an (Beginn, Ende,
    Betriebsaufnahme). `p64f/abs9` nennt Zubauten, der Text nur Umbauten. `antrag44Rechtzeitig` setzt die schriftliche Ablehnung voraus, ohne Eingabe
    (nur im Docstring): als Annahme kenntlich lassen oder als Parameter führen (nach Schweigen gibt es keinen Antrag nach Abs 1).

## Prüfblatt und Rechtsprechung

* „Keine Wirkung“ nachgelesen: §§ 8, 10 bis 16 ist **falsch für § 12**: § 41 Abs 3 Z 8 verweist auf § 12 Abs 2 Z 2 lit a und b (siehe Fund 6). §§ 53 bis 59 (§ 54 nur
  Eingabe in § 40 Abs 4) und § 62 (Vereinbarungen mit anderen Ländern) stimmen für die gerechneten Ergebnisse.
* VwGH-Abfrage zu § 43: gespeicherte Trefferliste zeigt genau 2001/11/0011; Rechtssatz und die zwei Zitate zu Ro 2014/10/0012 stimmen im Wortlaut.
* LVwG „0 Treffer“: nur die gespeicherten Ergebnisseiten gesehen; eine eigene Wiederholung ließ das RIS-Gate nicht zu. Ob die Norm-Schreibweise im
  LVwG-Formular greift, bleibt ungeprüft (so auch der Leser); der Kopfsatz „LVwG ohne Treffer“ sollte nicht mehr sagen als das.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1 | `neutrale_zeit_wels` mit 15. Juli, 127 und 54 Tagen; Prüfblatt ebenso. |
| 2 | Als Folgerung aus dem Ergebnis gekennzeichnet; Jugendwohlfahrt im Docstring und Kopf genannt. |
| 3 | Satz heißt `abs2_ohne_grund` und spricht nur von Abs 2; Abs 3 bleibt „Nicht modelliert“. |
| 4 | `kostenErsatzfaehig` zählt vor und zurück; bei Abweichung `offen`, Beispiel 31. August. |
| 5 | `kuendigungWirksam` gibt am Werktag nach einem freien 31. August `offen`; `tag` ist der Zugang. |
| 6 | `chronischKrankenwohnen` nimmt die Eingabe `stationaer`. |
| 7 | `pflichtDauert` nimmt das Erlöschen nach Satz 2. |
| 8 | Grenzen der offenen Tage auf den 20. September und 20. Juli 2019 vorgezogen. |
| 9 | Tag auf Satz 1 beschränkt, Satz 2 als nicht modelliert geführt. |
| 10 | Kopfaussagen eingeschränkt; `bescheidInFrist` vor 2020 `offen`. |
| 11 | `greift41` ist eine `Wertung`; § 31 Abs 4 im Docstring genannt. |
| 12 | § 70 Abs 6 unter „Nicht modelliert“; `hilfe` als Beginn der Hilfe beschrieben. |
| 13 | Begründungen zu § 64f Abs 6 und 9 berichtigt; die Ablehnung bleibt als Annahme im Docstring. |
| Prüfblatt, LVwG | § 12 berichtigt; der Kopf sagt nur, dass die Suche keine Treffer zeigte. |

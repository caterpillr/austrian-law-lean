<!-- ABSCHNITT einleitung -->
Ist ein schriftlicher Beschluss der Wohnungseigentümer in Ordnung, und bis wann kann man ihn anfechten?

<!-- ABSCHNITT gesetze -->
Geprüft wird nach § 24 WEG 2002 und den OGH-Rechtssätzen RS0108769 und RS0112201. Konnte sich ein Wohnungseigentümer nicht äußern, ist der Beschluss noch nicht wirksam. Fehlende Mehrheit, fehlende Hinweise im Vorschlag, eine unwirksame Vollmacht oder ein Stimmrechtsverstoß machen ihn anfechtbar, binnen eines Monats ab Anschlag. Fehler in den Angaben zur Frist (Hinweis, Tag des Anschlags, Ende) sind kein Anfechtungsgrund und verschieben die Frist nicht (OGH 5 Ob 20/16a, 5 Ob 183/24h). Ohne Anschlag läuft die Frist nicht. Ob fehlender Anschlag oder fehlende Zusendung den Beschluss anfechtbar machen, ist offen. Endet der Monat an einem Samstag, Sonntag oder Feiertag, läuft die Frist bis zum nächsten Werktag. Ob auch der Karfreitag die Frist verlängert, ist offen; verlassen Sie sich nicht darauf. Der Antrag muss bis dahin beim Gericht sein.

<!-- ABSCHNITT formular_text -->
Die Hausverwaltung der Mustergasse 12 (erfunden) schlägt eine höhere Rücklage vor und hängt das Ergebnis aus:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`UmlaufEntwurf`); der Text oben entsteht aus ihm (`formularText`), jedes Feld, das die Prüfung liest,
kommt darin als Satz vor, und die Vertretungen werden so eingeteilt, wie `Vertretung.wirksam` sie unterscheidet (Sätze
`Vertretung.art_wirksam` und `Vertretung.art_mem_alle`). Der Text ist so eine Ansicht desselben Werts. Der Wert hat Anteile, Stimmen,
Vertretungen, Anschlag und die Angaben der Bekanntmachung. `beispielEntwurf` ist das Muster mit den Fehlern aus dem Text. Der Satz `beispiel_entwurf_maengel` hält
die Anfechtungsgründe und die Fehler in der Bekanntmachung fest.

<!-- ABSCHNITT bericht_1 -->
Vier Anfechtungsgründe nach § 24 Abs 2 und 4 WEG und drei Fehler in der Bekanntmachung nach Abs 5. Das Ende der Frist, das der
Bericht ausrechnet (dritte Zeile), weicht von dem im Text des Beschlusses genannten ab; das ist ein Fehler, aber kein
Anfechtungsgrund.

<!-- ABSCHNITT bericht_2 -->
Das Musterdokument besteht die Prüfung; der Bericht nennt das Ende der Anfechtungsfrist.

<!-- ABSCHNITT bericht_3 -->
Hat auch nur ein Wohnungseigentümer noch keine Gelegenheit zur Äußerung bekommen, ist der Beschluss noch nicht wirksam
(§ 24 Abs 1 Satz 2 WEG, OGH RS0108769), gleichgültig wie die Abstimmung ausgegangen ist. Die Einschränkung, die sich nach
dem Gesetzestext aus Abs 6 ergibt, bildet das Modell nicht ab.

<!-- ABSCHNITT bericht_4 -->
Ohne Anschlag im Haus gibt es kein Fristende: Die Frist des § 24 Abs 6 WEG beginnt nicht zu laufen. Ob der Beschluss
deshalb anfechtbar ist, ist offen.

<!-- ABSCHNITT bericht_5 -->
Ein Stimmrechtsausschluss in eigener Sache (§ 24 Abs 3 WEG) wurde missachtet, und der Beschluss wurde nicht übersandt. Anfechtbar
macht das der Stimmrechtsverstoß; ob die fehlende Übersendung dazu etwas tut, ist offen.

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Umlaufbeschluss` importiert, `musterUmlaufbeschluss` mit
`{ musterUmlaufbeschluss with … }` abwandelt und `bericht` aufruft. Die Sätze am Ende von `Pruefungen/Umlaufbeschluss.lean`
gelten dagegen für **jeden** Entwurf, etwa dass ohne Gelegenheit für alle kein Beschluss ordnungsgemäß ist
(`ohne_gelegenheit_nie_ordnungsgemaess`) und dass ohne Anschlag keine Frist läuft (`ohne_anschlag_keine_frist`).

"""Offline regression tests for CELLAR article extraction. Run with python3 -I tools/coverage/test_articles.py."""

import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import articles


def article(number, content, title_class="title-article-norm"):
    return (f'<div class="eli-subdivision" id="art_{number}">'
            f'<p class="{title_class}">Article {number}</p>{content}</div>')


def document(enacting, annex=""):
    return (f'<html xmlns="http://www.w3.org/1999/xhtml"><body>'
            f'<div class="eli-subdivision" id="enc_1">{enacting}</div>{annex}</body></html>').encode()


class ArticleExtractionTests(unittest.TestCase):
    def test_deleted_article_at_end_of_subsection(self):
        text = document('<div id="sbs_2">' + article("57b", "<p>(deleted)</p>") + '</div>'
                        '<div id="sbs_3"><p>Subsection 3</p><p>Scope</p>' +
                        article("57c", "<p>A scheme applies.</p>") + '</div>')
        self.assertEqual(articles.document_articles(text), (["57c"], ["57b"]))

    def test_quote_does_not_create_an_article_of_the_amending_act(self):
        quoted = ('<p>The following provisions are inserted in the earlier act:</p>'
                  '<p class="title-article-quoted">Article 50a</p><p>First inserted rule.</p>'
                  '<p class="title-article-quoted">Article 50b</p><p>Second inserted rule.</p>')
        text = document(article("50a", "<p>A genuine rule of this act.</p>") +
                        article("520", quoted) + article("520aa", "<p>Final rule.</p>"))
        self.assertEqual(articles.document_articles(text), (["50a", "520", "520aa"], []))

    def test_one_deleted_paragraph_does_not_remove_the_article(self):
        text = document(article("3", "<p>▼M1</p><p>————</p><p>1a. A rule still applies.</p>"))
        self.assertEqual(articles.document_articles(text), (["3"], []))

    def test_original_oj_headings_and_separate_annex(self):
        enacting = article("1", "<p>A rule.</p>", "oj-ti-art")
        annex = '<div id="anx_1"><p>ANNEX I</p>' + article("2", "<p>Annex text.</p>") + '</div>'
        self.assertEqual(articles.document_articles(document(enacting, annex)), (["1"], []))

    def test_incomplete_marking_preserves_the_line_based_result(self):
        first = article("1", "<p>(deleted)</p>")
        for last in ('<p class="title-article-norm">Article 2</p><p>Second rule.</p>',
                     '<p>Article 2</p><p>Second rule.</p>',
                     article("2", "<p>Second rule.</p>").replace('id="art_2"', 'id="art_3"')):
            with self.subTest(last=last):
                text = document(first + '<p>Subsection 2</p>' + last)
                self.assertEqual(articles.document_articles(text), (["1", "2"], []))

    def test_body_outside_ordinary_paragraphs_preserves_line_based_result(self):
        for first in (article("1", "Direct text after the title."),
                      article("1", "<p>(deleted)</p>Text after the deleted paragraph."),
                      article("1", "") + "<p>Text outside the wrapper.</p>"):
            with self.subTest(first=first):
                text = document(first + article("2", "<p>Final rule.</p>"))
                self.assertEqual(articles.document_articles(text), (["1", "2"], []))

    def test_non_xml_html_with_subdivision_markup_preserves_the_line_based_result(self):
        text = document(article("13", "<p>An old HTML entity: &nbsp;</p>"))
        self.assertEqual(articles.document_articles(text), (["13"], []))

    def test_older_html_still_uses_the_line_parser(self):
        text = b'<html><body><p>Article 1<p>Original rule.<p>Article 2<p>(repealed)'
        self.assertEqual(articles.document_articles(text), (["1"], ["2"]))


if __name__ == "__main__":
    unittest.main()

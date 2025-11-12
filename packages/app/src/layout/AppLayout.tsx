import { purple } from '@ant-design/colors';
import {
  GoogleOutlined,
  LinkedinOutlined,
} from '@ant-design/icons';
import { Col, Layout, Row } from 'antd';
import { Content, Footer, Header } from 'antd/lib/layout/layout';
import Image from 'next/image';
import { ReactNode } from 'react';
import {
  APP_NAME,
  GITHUB,
  GMAIL,
  LINKEDIN,
} from '../Constants';
import logo from '../images/sudoku.png';

export default function AppLayout({ children }: { children: ReactNode }) {
  return (
    <Row>
      <Col span={24}>
        <Layout style={{ minHeight: '100vh' }}>
          <Header
            style={{
              position: 'fixed',
              zIndex: 1,
              width: '100%',
              background: purple.primary,
            }}
          >
            <Row align="center" gutter={20}>
              <Col>
                <Image src={logo.src} width={40} height={40} alt="logo" />
              </Col>
              <Col>
                <h1 style={{ color: 'white' }}>{APP_NAME}</h1>
              </Col>
            </Row>
          </Header>
          <Content style={{ marginTop: 60 }}>{children}</Content>
          <Footer
            style={{
              position: 'sticky',
              bottom: 0,
              textAlign: 'center',
            }}
          >
            

          </Footer>
        </Layout>
      </Col>
    </Row>
  );
}

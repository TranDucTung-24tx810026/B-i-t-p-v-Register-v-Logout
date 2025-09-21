<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="core1" uri="jakarta.tags.core"%>

<form action="login" method="post">

	<h2>Đăng Nhập </h2>

		<core1:if test="${alert !=null}">
			<h3 class="alert alert danger">${alert}</h3>
		</core1:if>
		<section>
			<label class="input login-input">
				<div class="input-group">
					<span class="input-group-addon"><i class="fa fa-user"></i></span> 
					<input type="text" placeholder="Tài khoản" name="username">
				</div>
			</label>
		</section>
		
		<section>
			<label class="input login-input">
				<div class="input-group">
					<span class="input-group-addon"><i class="fa fa-user"></i></span> 
					<input type="password" placeholder="Mật Khẩu" name="password">
				</div>
			</label>
		</section>
		
		<section>
			<label class="input login-input">
				<div class="input-group">
					<span class="input-group-addon"><i class="fa fa-user"></i></span> 
					<input type="submit" value="login">
				</div>
			</label>
		</section>
</form>